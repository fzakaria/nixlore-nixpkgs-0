From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitignore: add AGENTS.md and CLAUDE.md
Date: Wed, 22 Jul 2026 00:14:41 +0000
Message-ID: <544374.rc3626542873@nixpkgs.nixlore.dev>
In-Reply-To: <544374.patch.9b6be193ad98@nixpkgs.nixlore.dev>
References: <544374@nixpkgs.nixlore.dev> <544374.patch.9b6be193ad98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544374#discussion_r3626542873
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.gitignore b/.gitignore
> @@ -27,6 +27,9 @@ tags
>  .mypy_cache
>  __pycache__
>  
> +AGENTS.md
> +CLAUDE.md

nit (?)

```suggestion
/AGENTS.md
/CLAUDE.md
```

I don't anticipate these files outside the root, but it avoids surprising behavior
