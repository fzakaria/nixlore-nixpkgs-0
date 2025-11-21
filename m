From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Add services.nextcloud.settings.mail_* options
Date: Fri, 21 Nov 2025 13:25:21 +0000
Message-ID: <460529.rc2549757838@nixpkgs.nixlore.dev>
In-Reply-To: <460529.patch.2718336490b5@nixpkgs.nixlore.dev>
References: <460529@nixpkgs.nixlore.dev> <460529.patch.2718336490b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460529#discussion_r2549757838
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -978,6 +978,126 @@ in
> [...]
> +          };
> +          mail_smtpdebug = lib.mkOption {
> +            type = lib.types.bool;
> +            default = false;
> +            description = ''
> +              Enable SMTP class debugging.
> +              `loglevel` will likely need to be adjusted too. See docs:
> +              https://docs.nextcloud.com/server/latest/admin_manual/configuration_server/email_configuration.html#enabling-debug-mode

Specifying it like this results in a non-clickable link in the rendered manual.
I think wrapping in `<`/`>` is an option (or use proper markdown links which is probably nicer anyways given the length of the URL).
