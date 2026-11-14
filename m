From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dnspython: 2.9.0 -> 2.9.1
Date: Sat, 14 Nov 2026 19:37:25 +0000
Message-ID: <581860.rc4575354374@nixpkgs.nixlore.dev>
In-Reply-To: <581860.patch.8fb7b3eace11@nixpkgs.nixlore.dev>
References: <581860@nixpkgs.nixlore.dev> <581860.patch.8fb7b3eace11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581860#discussion_r4575354374
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
> @@ -47,11 +47,6 @@ buildPythonPackage rec {
>      "test_misc_good_WKS_text"
>    ];
> 
> -  postPatch = ''
> -    substituteInPlace pyproject.toml \
> -      --replace-fail 'uv_build>=0.9.21,<0.13.0' "uv_build"

I would like to keep this for the next time we update uv-build.
```diff
-      --replace-fail 'uv_build>=0.9.21,<0.13.0' "uv_build"
+      --replace-fail 'uv_build>=0.9.21,<0.14.0' "uv_build"
```
