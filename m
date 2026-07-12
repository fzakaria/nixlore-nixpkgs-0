From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove redundant `lib.mkOption` calls
Date: Sun, 12 Jul 2026 15:17:48 +0000
Message-ID: <538431.c4951690516@nixpkgs.nixlore.dev>
In-Reply-To: <538431@nixpkgs.nixlore.dev>
References: <538431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538431#issuecomment-4951690516
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These are not redundant. They verify/ensure that the overridden args are still valid option args.

Explain why the options below don’t use lib.mkOption. Any counterpoints must have solid evidence; otherwise I’ll take your arguments as bad-faith.

- https://github.com/NixOS/nixpkgs/blob/51f94999233f7a58fea13cd96659194b286f6174/nixos/modules/programs/regreet.nix#L99-L103
- https://github.com/NixOS/nixpkgs/blob/51f94999233f7a58fea13cd96659194b286f6174/nixos/modules/config/qt.nix#L87-L94
