From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ultralytics: 8.4.9 -> 8.4.13
Date: Mon, 09 Feb 2026 13:29:07 +0000
Message-ID: <488684.rc2782641551@nixpkgs.nixlore.dev>
In-Reply-To: <488684.patch.7b282d514ac3@nixpkgs.nixlore.dev>
References: <488684@nixpkgs.nixlore.dev> <488684.patch.7b282d514ac3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488684#discussion_r2782641551
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ultralytics/default.nix b/pkgs/development/python-modules/ultralytics/default.nix
> @@ -79,6 +79,9 @@ buildPythonPackage (finalAttrs: {
>      pytestCheckHook
>    ];
>  
> +  # Fatal Python error: Segmentation fault for x86_64 Darwin in tests/python.py
> +  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
> +

```suggestion
```
