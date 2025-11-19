From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Wed, 19 Nov 2025 16:06:14 +0000
Message-ID: <461699.rc2542665259@nixpkgs.nixlore.dev>
In-Reply-To: <461699.rc2540202866@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.rc2540202866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2542665259
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -377,6 +377,9 @@ mapAliases {
>    cargo-espflash = throw "'cargo-espflash' has been renamed to/replaced by 'espflash'"; # Converted to throw 2025-10-27
>    cargonode = throw "'cargonode' has been removed due to lack of upstream maintenance"; # Added 2025-06-18
>    cask = throw "'cask' has been renamed to/replaced by 'emacs.pkgs.cask'"; # Converted to throw 2025-10-27
> +  cataclysm-dda = cataclysmPackages.dark-days-ahead.withTiles; # Added 2025-11-13

No, this is an alias and should be marked as so.
