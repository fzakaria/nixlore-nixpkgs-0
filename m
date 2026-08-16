From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eglot-x: init at 0.6
Date: Sun, 16 Aug 2026 16:42:47 +0000
Message-ID: <552848.rc3792250009@nixpkgs.nixlore.dev>
In-Reply-To: <552848.patch.89a7d4e4bddc@nixpkgs.nixlore.dev>
References: <552848@nixpkgs.nixlore.dev> <552848.patch.89a7d4e4bddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552848#discussion_r3792250009
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13611,6 +13611,12 @@
> [...]
>      name = "John Children";
>    };
> +  johnhamelink = {
> +    email = "me@johnhame.link";
> +    github = "johnhamelink";
> +    githubId = 101739;
> +    name = "John Hamelink";
> +  };

This should be put into its own commit and this commit should be before the commit adding `eglot-x`.  See https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer
