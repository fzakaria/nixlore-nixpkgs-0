From: "darkone-linux" <darkone-linux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxicloud: init module
Date: Fri, 05 Jun 2026 20:59:44 +0000
Message-ID: <516113.rc3365358977@nixpkgs.nixlore.dev>
In-Reply-To: <516113.rc3364886838@nixpkgs.nixlore.dev>
References: <516113@nixpkgs.nixlore.dev> <516113.rc3364886838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516113#discussion_r3365358977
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

> Well the env var seems to be properly exported and i don't see a typo, so i'd guess it's probably an upstream issue?

It's possible; I don't see anything unusual so far, but I haven't looked very hard...
