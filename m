From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Initial Categories implementation
Date: Sat, 05 Dec 2026 07:42:28 +0000
Message-ID: <559645.c7434332600@nixpkgs.nixlore.dev>
In-Reply-To: <559645@nixpkgs.nixlore.dev>
References: <559645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559645#issuecomment-7434332600
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested 834d567503d1 on x86_64-linux (eval only).

- Conflicts with master in `rl-2611.section.md`. 26.11 has branched, so the entry belongs in `rl-2705.section.md`.
- The JSON output has no facet or key: `nix-instantiate --eval --strict --json -A libipuz.meta.categories` gives `[{"name":"Puzzle"},{"name":"C"},…]`. Consumers of `packages.json` must match by `name`, and "Debian" and "Source Code" are each used by two categories.
