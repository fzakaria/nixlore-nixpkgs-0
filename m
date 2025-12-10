From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ygege: init at 0.7.1
Date: Wed, 10 Dec 2025 00:53:50 +0000
Message-ID: <469008.rc2604832141@nixpkgs.nixlore.dev>
In-Reply-To: <469008.patch.ceb47dacc43e@nixpkgs.nixlore.dev>
References: <469008@nixpkgs.nixlore.dev> <469008.patch.ceb47dacc43e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469008#discussion_r2604832141
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ygege.nix b/nixos/modules/services/web-apps/ygege.nix
> @@ -0,0 +1,110 @@
> [...]
> +      default = {
> +        BIND_IP = "127.0.0.1";
> +        BIND_PORT = "8715";
> +        LOG_LEVEL = "warn";
> +      };
> +      example = {
> +        YGG_USERNAME = "your_ygg_username";
> +        YGG_PASSWORD = "your_ygg_password";

There should probably be a warning in the vein of `users.users.*.password` that this will end up in the world-readable store.
