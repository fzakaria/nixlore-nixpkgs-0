From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Thu, 14 May 2026 19:28:54 +0000
Message-ID: <496325.rc3243768782@nixpkgs.nixlore.dev>
In-Reply-To: <496325.rc3243486890@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev> <496325.rc3243486890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#discussion_r3243768782
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,338 @@
> [...]
> +              };
> +
> +              credentials = lib.mkOption {
> +                type = attrsOf lib.types.path;
> +                default = { };
> +                example = {
> +                  WORKER1_TOKEN = "/run/keys/worker1";
> +                };

Thanks! Works well, I think an example for the `settings` option would help many people :)
