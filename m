From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Thu, 15 Oct 2026 14:36:07 +0000
Message-ID: <445238.rc4284347471@nixpkgs.nixlore.dev>
In-Reply-To: <445238.rc3609474283@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.rc3609474283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r4284347471
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wanderer.nix b/nixos/modules/services/web-apps/wanderer.nix
> @@ -0,0 +1,270 @@
> [...]
> +            type = types.bool;
> +            default = true;
> +            description = "wanderer requires a meilisearch instance. By default, one is started. If set to `false`, you need to manually configure an instance.";
> +          };
> +
> +          url = mkOption {
> +            type = types.str;
> +            default = "http://127.0.0.1:7700";

oops, yes. done.
