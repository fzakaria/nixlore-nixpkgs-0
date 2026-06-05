From: "darkone-linux" <darkone-linux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxicloud: init module
Date: Fri, 05 Jun 2026 19:25:59 +0000
Message-ID: <516113.rc3364886838@nixpkgs.nixlore.dev>
In-Reply-To: <516113.patch.739df6f3e126@nixpkgs.nixlore.dev>
References: <516113@nixpkgs.nixlore.dev> <516113.patch.739df6f3e126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516113#discussion_r3364886838
X-GitHub-Login: darkone-linux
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

Even though this option is set to `false`, the quota is enabled on my system (1 GB per user)
