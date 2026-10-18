From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabularis: 0.22.0 -> 0.28.0
Date: Sun, 18 Oct 2026 23:07:46 +0000
Message-ID: <574195.rc4309161645@nixpkgs.nixlore.dev>
In-Reply-To: <574195.patch.b67ec07c334c@nixpkgs.nixlore.dev>
References: <574195@nixpkgs.nixlore.dev> <574195.patch.b67ec07c334c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574195#discussion_r4309161645
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabularis/package.nix b/pkgs/by-name/ta/tabularis/package.nix
> @@ -19,26 +19,27 @@ let
>  in
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "tabularis";
> -  version = "0.22.0";
> +  version = "0.28.0";
>    __structuredAttrs = true;
> +  __darwinAllowLocalNetworking = true;

Thanks! Can you move this down, right before `passthru`.
