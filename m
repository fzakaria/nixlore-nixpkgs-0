From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsp-tree-sitter: 0.0.18 -> 0.1.1
Date: Wed, 12 Nov 2025 01:45:17 +0000
Message-ID: <459340.c3519507131@nixpkgs.nixlore.dev>
In-Reply-To: <459340@nixpkgs.nixlore.dev>
References: <459340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459340#issuecomment-3519507131
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version bump by itself would've introduced build failures if you didn't manually update all the other related packages because of an API change.

That's one of the criteria for a change to be considered breaking under: https://github.com/NixOS/nixpkgs/blob/90ba5acc20352666661bfaa50ac0418e1ef5b217/maintainers/README.md#breaking-changes.

Exhaustively fixing everything that was broken by the update doesn't change that it was a breaking update.
