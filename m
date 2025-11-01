From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Sat, 01 Nov 2025 15:06:23 +0000
Message-ID: <425872.rc2483759277@nixpkgs.nixlore.dev>
In-Reply-To: <425872.rc2482712104@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev> <425872.rc2482712104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2483759277
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/booklore.nix b/nixos/modules/services/web-apps/booklore.nix
> @@ -0,0 +1,331 @@
> [...]
> +          To set a database password use DATABASE_PASSWORD
> +          ```
> +          DATABASE_PASSWORD=<pass>
> +          ```
> +        '';
> +      };
> +
> +      secretFiles = mkOption {

There are secret management frameworks that make it easier to have one file per secret, so by having both the user can choose the more convenient option
