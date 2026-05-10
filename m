From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: add patch reverting problematic commit from upstream
Date: Sun, 10 May 2026 18:46:06 +0000
Message-ID: <514839.c4416055407@nixpkgs.nixlore.dev>
In-Reply-To: <514839@nixpkgs.nixlore.dev>
References: <514839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514839#issuecomment-4416055407
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afh It is clear from the discussions of https://github.com/NixOS/nixpkgs/pull/514498 that the patch from upstream is far from a mergeable state and I don't think we can get it in a workable state before the cut-off, can we merge this one and discuss it further after the 26.11 branch cut-off?

Also, before you ask, https://github.com/NixOS/nixpkgs/pull/518515/ is not good either because this issue affects home-manager too and probably nix-darwin, while https://github.com/NixOS/nixpkgs/pull/518515/ focuses fixing only `man 5 configuration.nix` issue.

> I'm not sure if I'm reading the release schedule wrong, but since both these PRs target staging won't the 18th be too late?

We can still backport patches after the cut-off. Ideally for a patch like this one (that rebuilds multiple packages) we wouldn't do so, but I think this issue is too big to let it affect a stable branch.
