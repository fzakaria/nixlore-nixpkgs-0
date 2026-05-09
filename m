From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mruby: 3.3.0 -> 4.0.0
Date: Sat, 09 May 2026 22:45:56 +0000
Message-ID: <512395.rc3213999823@nixpkgs.nixlore.dev>
In-Reply-To: <512395.patch.783c66bed0ba@nixpkgs.nixlore.dev>
References: <512395@nixpkgs.nixlore.dev> <512395.patch.783c66bed0ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512395#discussion_r3213999823
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -19766,6 +19766,12 @@
> [...]
>      matrix = "@alessio:caiazza.info";
>    };
> +  nomadium = {
> +    email = "miguel@miguel.cc";
> +    github = "nomadium";
> +    githubId = 79817;
> +    name = "Miguel Landaeta";
> +  };

please split this hunk out to separate commit titled `maintainers: add nomadium`, preceding the bump commit
