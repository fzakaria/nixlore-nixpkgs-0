From: "Arthur-Ficial" <Arthur-Ficial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apfel-llm: 1.0.5 -> 1.6.1
Date: Mon, 29 Jun 2026 07:24:13 +0000
Message-ID: <531907.c4829973562@nixpkgs.nixlore.dev>
In-Reply-To: <531907@nixpkgs.nixlore.dev>
References: <531907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531907#issuecomment-4829973562
X-GitHub-Login: Arthur-Ficial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi 👋 — friendly ping from the package maintainer (I maintain `apfel-llm` in nixpkgs).

This PR has been open since 2026-06-23 and CI is green on aarch64-darwin. It's a straightforward version bump (1.0.5 → 1.6.1) touching only `pkgs/by-name/ap/apfel-llm/package.nix`.

The r-ryantm bot can't auto-open or auto-merge this package because it's `meta.platforms = [ "aarch64-darwin" ]` only — the bot's x86_64-linux worker refuses to evaluate it, so committer action is the only path forward.

Would any Darwin committer (@reckenrode, @toonn, or anyone with bandwidth) be willing to take a look and merge if everything looks good?

**Also a process question:** with r-ryantm structurally unable to handle aarch64-darwin-only packages, version drift is inevitable (we're currently 6 versions behind). Is there a recommended pattern for maintainers of Darwin-only packages to keep nixpkgs in sync? e.g. should I be subscribing to a review queue, adding to a watch list, or something else? Any guidance welcome — I'd like to set up a sustainable process so future bumps don't stall like this one.

Thanks in advance!
