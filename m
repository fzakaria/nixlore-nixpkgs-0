From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-rebase: add -f to the filter-branch invocation
Date: Sat, 23 Aug 2025 16:18:43 +0000
Message-ID: <432514.c3217149177@nixpkgs.nixlore.dev>
In-Reply-To: <432514@nixpkgs.nixlore.dev>
References: <432514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432514#issuecomment-3217149177
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: Although... if you get the reformatting for the codeblocks, but their format changes.. that looks more like "latest treefmt, but outdated nixfmt". You might need to run all of these inside a nix-shell, so that the nixfmt available is 1.0.0. It could be that you ran it outside a nix-shell and had system-wide nixfmt installed from nixfmt-classic or so?

Probably. I guess I should revise my entire dev setup for nixpkgs now to avoid further of these issues.

The change itself should still be valid, no? @wolfgangwalther
