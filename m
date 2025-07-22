From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: add config for private files directory
Date: Tue, 22 Jul 2025 04:49:01 +0000
Message-ID: <427260.rc2221120951@nixpkgs.nixlore.dev>
In-Reply-To: <427260.patch.711f3730a975@nixpkgs.nixlore.dev>
References: <427260@nixpkgs.nixlore.dev> <427260.patch.711f3730a975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427260#discussion_r2221120951
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -80,6 +80,13 @@ let
>            '';
>          };
>  
> +        privateFilesDir = mkOption {
> +          type = types.path;
> +          default = "/var/lib/drupal/${name}/private";

IIRC, systemd provides a place to store private files. I'll look a bit later.
