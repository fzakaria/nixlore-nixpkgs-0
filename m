From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] protonvpn-gui: 4.9.7 -> 4.12.0
Date: Thu, 30 Oct 2025 23:39:31 +0000
Message-ID: <456599.rc2479809165@nixpkgs.nixlore.dev>
In-Reply-To: <456599.patch.7d15ecc6059b@nixpkgs.nixlore.dev>
References: <456599@nixpkgs.nixlore.dev> <456599.patch.7d15ecc6059b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456599#discussion_r2479809165
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-vpn-local-agent/default.nix b/pkgs/development/python-modules/proton-vpn-local-agent/default.nix
> @@ -38,6 +38,7 @@ buildPythonPackage rec {
>      cargo
>      rustPlatform.cargoSetupHook
>      rustPlatform.cargoBuildHook
> +    python.pkgs.pip

```suggestion
```
