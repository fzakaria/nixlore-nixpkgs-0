From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: update on 2026-01-07
Date: Wed, 07 Jan 2026 20:56:07 +0000
Message-ID: <477806.r3636768308@nixpkgs.nixlore.dev>
In-Reply-To: <477806@nixpkgs.nixlore.dev>
References: <477806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477806#pullrequestreview-3636768308
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477806 --package vimPlugins`
Commit: `68db8f55ec0103cb12e08acc436dbd0b9a2718ee`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- vimPlugins.coc-sumneko-lua: #477865
- vimPlugins.go-nvim: #477519
- vimPlugins.vim-clap: dependency fails. but the dependency is packaged by us, so we should fix it (though I don't think fixing some rust package is in scope of this PR)

  :white_check_mark: 2285 packages built:

    truncated

Reviewed-by: PerchunPak <PerchunPak@users.noreply.github.com>
