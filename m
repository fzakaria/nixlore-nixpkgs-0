From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat-matrix-rs: init at 0-unstable-2025-10-09
Date: Fri, 20 Feb 2026 00:07:28 +0000
Message-ID: <491595.rc2830736717@nixpkgs.nixlore.dev>
In-Reply-To: <491595.patch.71a463d72376@nixpkgs.nixlore.dev>
References: <491595@nixpkgs.nixlore.dev> <491595.patch.71a463d72376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491595#discussion_r2830736717
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -29937,6 +29931,12 @@
> [...]
>      name = "Zack Newman";
>    };
> +  zodman = {
> +    github = "zodman";
> +    githubId = 44167;
> +    name = "Andres Vargas";
> +    email = "zodman@gmail.com";
> +  };

Please add yourself to `maintainer-list.nix` in a separate commit titled `maintainers: add <handle>`. See [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/73d9a1c6ec12965be0fdfae4d160ea6cdb88add9/maintainers/README.md#how-to-become-a-maintainer).
