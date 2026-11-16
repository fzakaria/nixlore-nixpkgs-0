From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Mon, 16 Nov 2026 18:17:37 +0000
Message-ID: <551532.rc4589668212@nixpkgs.nixlore.dev>
In-Reply-To: <551532.patch.a9e503de5d28@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev> <551532.patch.a9e503de5d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#discussion_r4589668212
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-vpn-api-core/default.nix b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
> @@ -21,33 +25,68 @@
> [...]
>    requests,
> +  rustc,
> +  rustPlatform,
>    sentry-sdk,
>    setuptools,
>  }:
>  
>  buildPythonPackage rec {

```suggestion
buildPythonPackage (finalAttrs {
```
Nit: use `finalAttrs`.
