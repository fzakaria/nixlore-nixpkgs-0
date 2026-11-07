From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: backport loaddefs-gen fixes
Date: Sat, 07 Nov 2026 12:27:58 +0000
Message-ID: <583977.c6706936614@nixpkgs.nixlore.dev>
In-Reply-To: <583977@nixpkgs.nixlore.dev>
References: <583977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583977#issuecomment-6706936614
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> may revisit hacking around this in melpa2nix if I stumble across another broken package... 

Or patch the specific Emacs lisp package in Nixpkgs using a similar workaround.

It is better to work around this issue in specific Emacs lisp package upstream.

> > please rebase it onto nixpkgs-unstable
> 
> Ugh, missed that bit in CONTRIBUTING

Just to be clear, this is not _necessary_ and it is fine to not do it. 

Doing so has some benefits for others to build and test your PR.

Even if you do not do it, people who want to build and test your PR can still cherry-pick your commits themselves.
