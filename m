From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nengo: 4.0.0 -> 4.1.0
Date: Thu, 21 May 2026 02:54:51 +0000
Message-ID: <518880.rc3278369402@nixpkgs.nixlore.dev>
In-Reply-To: <518880.patch.9ef736f8a86f@nixpkgs.nixlore.dev>
References: <518880@nixpkgs.nixlore.dev> <518880.patch.9ef736f8a86f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518880#discussion_r3278369402
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nengo/default.nix b/pkgs/development/python-modules/nengo/default.nix
> @@ -10,16 +10,16 @@
>    scikit-learn,
>  }:
>  
> -buildPythonPackage rec {

```
buildPythonPackage (finalAttrs: {
```

We have `finalAttrs` in `buildPython*` now, so we can use it here to reference metadata such as the version.
