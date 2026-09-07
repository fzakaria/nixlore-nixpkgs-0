From: "bmrips" <bmrips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: add setting for CLI options
Date: Mon, 07 Sep 2026 08:05:04 +0000
Message-ID: <498378.c5567400176@nixpkgs.nixlore.dev>
In-Reply-To: <498378@nixpkgs.nixlore.dev>
References: <498378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498378#issuecomment-5567400176
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Two non-blocking notes:
> 
>     * The base is from 2026-03-08 (~106k commits behind). Worth a rebase so ofborg evaluates against current master — it's a clean pick, and master's own removal of the unused `flatten` binding makes your first hunk a no-op now.
> 
>     * No test instance sets `options`; one line in `nixos/tests/btrbk.nix` would give the new code path CI coverage.

Ok, I've rebased onto nixos-unstable and set `options` in `nixos/tests/btrbk.nix`.
