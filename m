From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: 2.14.2 -> 2.14.3
Date: Sun, 17 May 2026 10:59:57 +0000
Message-ID: <516047.r4305318597@nixpkgs.nixlore.dev>
In-Reply-To: <516047@nixpkgs.nixlore.dev>
References: <516047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516047#pullrequestreview-4305318597
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff: https://gitlab.freedesktop.org/freetype/freetype/-/compare/VER-2-14-2...VER-2-14-3

Built and tested on `x86_64-linux`, `aarch64-linux` and `x86_64-darwin`.

> CHANGES BETWEEN 2.14.2 and 2.14.3 (2026-Mar-22)
> 
>   I. IMPORTANT BUG FIXES
> 
>   - A bunch of potential security problems have been found.  All users
>     should update.
> 
> 
>   II. MISCELLANEOUS
> 
>   - If configuration option `TT_CONFIG_OPTION_GPOS_KERNING` is active,
>     GPOS-based kerning could miss some  value pairs (bug introduced in
>     version 2.14.0).

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
