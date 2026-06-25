From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2026.5.0 -> 2026.6.0, migrated to finalAttrs
Date: Thu, 25 Jun 2026 22:44:11 +0000
Message-ID: <535399.rc3478114037@nixpkgs.nixlore.dev>
In-Reply-To: <535399.patch.63ba3230afaf@nixpkgs.nixlore.dev>
References: <535399@nixpkgs.nixlore.dev> <535399.patch.63ba3230afaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535399#discussion_r3478114037
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -70,6 +66,9 @@ buildNpmPackage rec {
>    '';
>  
>    nodejs = nodejs_22;
> +  icon = "bitwarden";
> +  electron = electron_39;
> +  description = "Secure and free password manager for all of your devices";

I don't think this is a good solution for making them work with `finalAttrs`.
