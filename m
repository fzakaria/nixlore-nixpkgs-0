From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2026-06-04
Date: Fri, 05 Jun 2026 00:21:44 +0000
Message-ID: <528047.c4627079184@nixpkgs.nixlore.dev>
In-Reply-To: <528047@nixpkgs.nixlore.dev>
References: <528047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528047#issuecomment-4627079184
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 528047 --package vimPlugins.notmuch-vim --package vimPlugins.faster-nvim --package vimPlugins.openscad-nvim` Commit: `b47cff43f1eb6e151c86abf5ba92854eb2f85641`
> ### `x86_64-linux`
> ❌ 3 packages failed to build:
> 
> 
> vimPlugins.faster-nvim

Oops I didn't add `allowUnfree` to my script for only running changed packages.. looking into these 3 real quick.
