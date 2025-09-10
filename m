From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/readline: init
Date: Wed, 10 Sep 2025 22:34:37 +0000
Message-ID: <441801.rc2338056286@nixpkgs.nixlore.dev>
In-Reply-To: <441801.rc2337443733@nixpkgs.nixlore.dev>
References: <441801@nixpkgs.nixlore.dev> <441801.rc2337443733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441801#discussion_r2338056286
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/readline.nix b/nixos/modules/programs/readline.nix
> @@ -0,0 +1,136 @@
> [...]
> +      '';
> +    };
> +
> +    rhel = lib.mkOption {
> +      type = lib.types.bool;
> +      default = true;
> +      example = false;
> +      description = "Use borrowed from CentOS config.";

yes the description could be a bit more descriptive. Like `description = "Use the legacy configuration which originates from CentOS";` to make it clear that setting is responsible for keeping the old behavior.
