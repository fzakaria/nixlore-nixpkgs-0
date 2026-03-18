From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyseerr: rename jellyseerr to seerr
Date: Wed, 18 Mar 2026 00:38:12 +0000
Message-ID: <500782.rc2950233172@nixpkgs.nixlore.dev>
In-Reply-To: <500782.patch.9554143746e6@nixpkgs.nixlore.dev>
References: <500782@nixpkgs.nixlore.dev> <500782.patch.9554143746e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500782#discussion_r2950233172
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -215,6 +215,7 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
> 
>  - `lunarvim` package has been removed, as it was abandoned upstream and relied on an old version of `neovim` to work properly.
> 
> +- `jellyseerr` has been renamed to `seerr`. Default data directory moved from `/var/lib/jellyseerr` to `/var/lib/seerr/config`.

I think this should explicitly call out the state version gating like some other updates (like Stalwart) do.
