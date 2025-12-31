From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.35.0 -> 1.35.1
Date: Wed, 31 Dec 2025 14:37:42 +0000
Message-ID: <475548.rc2655489502@nixpkgs.nixlore.dev>
In-Reply-To: <475548.rc2655458844@nixpkgs.nixlore.dev>
References: <475548@nixpkgs.nixlore.dev> <475548.rc2655458844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475548#discussion_r2655489502
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vaultwarden/webvault.nix b/pkgs/by-name/va/vaultwarden/webvault.nix
> @@ -11,7 +11,7 @@
>  
>  buildNpmPackage rec {
>    pname = "vaultwarden-webvault";
> -  version = "2025.12.0.0";
> +  version = "2025.12.1.0";
>  
>    # doesn't build with newer versions
>    nodejs = nodejs_22;

A quick test indicates that it does not. Maybe it can work if some more effort is put into it, but it looks like upstream still uses nodejs version 20(?) :)
