From: "flashonfire" <flashonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxicloud: init module
Date: Fri, 05 Jun 2026 20:24:20 +0000
Message-ID: <516113.rc3365177390@nixpkgs.nixlore.dev>
In-Reply-To: <516113.rc3364886838@nixpkgs.nixlore.dev>
References: <516113@nixpkgs.nixlore.dev> <516113.rc3364886838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516113#discussion_r3365177390
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/oxicloud.nix b/nixos/modules/services/web-apps/oxicloud.nix
> @@ -0,0 +1,550 @@
> [...]
> +      };
> +
> +      features = {
> +        userStorageQuotas = lib.mkOption {
> +          type = lib.types.bool;
> +          default = false;
> +          description = "Enable per-user storage quotas.";
> +        };

anyway i'm thinking about removing all these options since oxicloud is such a fast paced project and they keep adding and removing config options. This PR isn't even merged yet and the config already changed. It would probably be easier to just expose a way to add env vars just like vaultwarden does and call it a day
