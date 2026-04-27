From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hurl: 7.1.0 -> 8.0.1
Date: Mon, 27 Apr 2026 15:18:50 +0000
Message-ID: <513991.rc3148356482@nixpkgs.nixlore.dev>
In-Reply-To: <513991.r4182110849@nixpkgs.nixlore.dev>
References: <513991@nixpkgs.nixlore.dev> <513991.r4182110849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513991#discussion_r3148356482
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -107,6 +107,8 @@
>  
>  - `nodePackages.coc-go` and `nodePackages.coc-tsserver`, along with their vim plugins, have been removed from nixpkgs due to being unmaintained.
>  
> +- `hurl` has been updated to `8.0.0` which has some breaking changes. See [upstream changelog](https://github.com/Orange-OpenSource/hurl/releases/tag/8.0.0) for details.

According to the release schedule #503391 it's already too late for breaking changes in 26.05, so we will need to wait until branch-off on <del>2026-05-18</del> 2026-05-24. This line should then be moved into `rl-2611.section.md`
