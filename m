From: "ulic75" <ulic75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Wed, 05 Aug 2026 14:31:57 +0000
Message-ID: <490985.rc3721431169@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.716e8be9571e@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.716e8be9571e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r3721431169
X-GitHub-Login: ulic75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -1,168 +1,668 @@
> [...]
> +                  default = cfg.routing.file;
> +                  defaultText = literalExpression "cfg.routing.file";
> +                  description = "Load dynamic configuration from one or more .yml or .toml files in a directory";
> +                };
> +                directory = mkOption {
> +                  default = cfg.routing.dir;
> +                  defaultText = literalExpression "cfg.routing.dir";
> +                  description = "Load dynamic configuration from a file.";

Is this description flip flopped with the file description above?
