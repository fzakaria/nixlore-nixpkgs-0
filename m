From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.115.0 -> 0.115.1
Date: Tue, 25 Aug 2026 19:13:10 +0000
Message-ID: <556319.rc3856381944@nixpkgs.nixlore.dev>
In-Reply-To: <556319.rc3856218500@nixpkgs.nixlore.dev>
References: <556319@nixpkgs.nixlore.dev> <556319.rc3856218500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556319#discussion_r3856381944
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nushell/plugins/polars/package.nix b/pkgs/by-name/nu/nushell/plugins/polars/package.nix
> @@ -12,7 +12,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "nu_plugin_polars";
>    inherit (nushell) version src;
>  
> -  cargoHash = "sha256-Vby1x3/W1IUs73bFz/+AZpn4IepWScqrGp0tXlF6an4=";

Oh, of course that should have been obvious..
