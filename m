From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxibooru: init at 0.9.0; nixos/oxibooru: init at 0.9.0
Date: Thu, 02 Jul 2026 22:18:33 +0000
Message-ID: <533760.rc3516386703@nixpkgs.nixlore.dev>
In-Reply-To: <533760.rc3512440878@nixpkgs.nixlore.dev>
References: <533760@nixpkgs.nixlore.dev> <533760.rc3512440878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533760#discussion_r3516386703
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/oxibooru.nix b/nixos/modules/services/web-apps/oxibooru.nix
> @@ -0,0 +1,388 @@
> [...]
> +                  example = "App <noreply@example.org>";
> +                  description = "Content of the From header.";
> +                };
> +              };
> +
> +              data_url = mkOption {
> +                type = types.str;
> +                default = "${cfg.server.settings.domain}/data/";

Thanks indeed you're right!
