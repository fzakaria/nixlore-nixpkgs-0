From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipekit: init at 6.65.5
Date: Sun, 24 May 2026 18:10:54 +0000
Message-ID: <522171.rc3295096323@nixpkgs.nixlore.dev>
In-Reply-To: <522171.patch.8925b49673f2@nixpkgs.nixlore.dev>
References: <522171@nixpkgs.nixlore.dev> <522171.patch.8925b49673f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522171#discussion_r3295096323
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13479,6 +13479,12 @@
> [...]
>      name = "James Cleverley-Prance";
>    };
> +  jpz13 = {
> +    email = "jp@pipekit.io";
> +    github = "JPZ13";
> +    githubId = 6625432;
> +    name = "J.P. Zivalich";
> +  };

This should be its own commit : `maintainers: add jpz13`.
It should be the first commit.
