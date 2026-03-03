From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nim: huge refactor of versioning
Date: Tue, 03 Mar 2026 08:55:17 +0000
Message-ID: <461756.rc2876962014@nixpkgs.nixlore.dev>
In-Reply-To: <461756.rc2809017417@nixpkgs.nixlore.dev>
References: <461756@nixpkgs.nixlore.dev> <461756.rc2809017417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461756#discussion_r2876962014
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -158,12 +158,12 @@
>  
>  - `vimPlugins.nvim-treesitter` has been updated to `main` branch, which is a full and incompatible rewrite. If you can't or don't want to update, you should use `vimPlugins.nvim-treesitter-legacy`.
>  
> +- `nim1` and respective aliases have been removed due to entering EOL; please migrate to `nim` (nim 2).
> +

I will do this reduce "churn" this will be in the recent commit.
UPDATE: added.
