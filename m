From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diskonaut-ng: init at 0.13.2
Date: Fri, 27 Feb 2026 11:21:09 +0000
Message-ID: <465532.rc2863845957@nixpkgs.nixlore.dev>
In-Reply-To: <465532.patch.f1b59d97c813@nixpkgs.nixlore.dev>
References: <465532@nixpkgs.nixlore.dev> <465532.patch.f1b59d97c813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465532#discussion_r2863845957
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9931,6 +9823,12 @@
> [...]
>      name = "greg";
>    };
> +  gregshuflin = {
> +    email = "greg@everdayimshuflin.com";
> +    github = "neunenak";
> +    githubId = "311545";
> +    name = "Greg Shuflin";
> +  };

You don't need #494691, you could have split the commit here into 2:
1. maintainers: add gregshuflin
2. diskonaut-ng: init at 0.13.1
