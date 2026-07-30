From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shiki: init at 0.8.2
Date: Thu, 30 Jul 2026 01:52:38 +0000
Message-ID: <546353.rc3679339995@nixpkgs.nixlore.dev>
In-Reply-To: <546353.patch.d26acc3f2e33@nixpkgs.nixlore.dev>
References: <546353@nixpkgs.nixlore.dev> <546353.patch.d26acc3f2e33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546353#discussion_r3679339995
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -25256,6 +25256,12 @@
> [...]
>      name = "Arijit Basu";
>    };
> +  sazardev = {
> +    email = "cerberusprogrammer@gmail.com";
> +    github = "sazardev";
> +    githubId = 66286300;
> +    name = "Omar Flores Salazar";
> +  };

adding yourself to the maintainer list should be a separate commit, something like `maintainers: add sazardev` (https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer)
