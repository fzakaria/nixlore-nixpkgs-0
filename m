From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsp-tree-sitter: 0.0.18 -> 0.1.1
Date: Tue, 11 Nov 2025 14:29:19 +0000
Message-ID: <459340.c3517182929@nixpkgs.nixlore.dev>
In-Reply-To: <459340@nixpkgs.nixlore.dev>
References: <459340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459340#issuecomment-3517182929
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the dependents build with this PR, but the version bump was still a breaking change: https://github.com/NixOS/nixpkgs/blob/90ba5acc20352666661bfaa50ac0418e1ef5b217/maintainers/README.md#breaking-changes.

@GaetanLepage & @doronbehar I'm not sure if you saw my earlier comment:

> Following the [release schedule](https://github.com/NixOS/nixpkgs/issues/443568), we'll just need to wait until November 23rd to merge the change. We could also target this to staging and merge on the 12th.

I don't think it would be worth reverting now that's it's merged though.
