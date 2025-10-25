From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trezor: 0.13.10 -> 0.20.0
Date: Sat, 25 Oct 2025 22:37:38 +0000
Message-ID: <455630.rc2463110369@nixpkgs.nixlore.dev>
In-Reply-To: <455630.patch.05ae75ce8df7@nixpkgs.nixlore.dev>
References: <455630@nixpkgs.nixlore.dev> <455630.patch.05ae75ce8df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455630#discussion_r2463110369
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trezor/default.nix b/pkgs/development/python-modules/trezor/default.nix
> @@ -39,12 +42,17 @@ buildPythonPackage rec {
> [...]
>      shamir-mnemonic
>      slip10
>      typing-extensions
>    ]
> -  ++ lib.optionals stdenv.hostPlatform.isLinux [ trezor-udev-rules ];
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    bleak
> +    trezor-udev-rules

```suggestion
```
not a Python package
