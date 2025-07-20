From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Sun, 20 Jul 2025 13:17:41 +0000
Message-ID: <425872.rc2217805984@nixpkgs.nixlore.dev>
In-Reply-To: <425872.patch.013ffe8fb457@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev> <425872.patch.013ffe8fb457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2217805984
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/booklore.nix b/nixos/modules/services/web-apps/booklore.nix
> @@ -0,0 +1,310 @@
> [...]
> +          DATABASE_PASSWORD = "/run/secrets/booklore_database_passwd";
> +        };
> +        default = { };
> +        description = ''
> +          Attribute set containing paths to files to add to the environment of BookLore.
> +          The files are not added to the nix store, so they can be used to pass secrets to BookLore.
> +          Refer to the [documentation](https://github.com/adityachandelgit/BookLore?tab=readme-ov-file#-remote-authentication-trusted-header-sso-forward-auth) for options.
> +          To set a database password use DATABASE_PASSWORD:

Missing last part of comment?
