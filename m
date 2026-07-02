From: "Arthur-Ficial" <Arthur-Ficial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apfel-llm: 1.6.1 -> 1.7.0
Date: Thu, 02 Jul 2026 08:56:15 +0000
Message-ID: <537664.c4863963917@nixpkgs.nixlore.dev>
In-Reply-To: <537664@nixpkgs.nixlore.dev>
References: <537664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537664#issuecomment-4863963917
X-GitHub-Login: Arthur-Ficial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi 👋 — friendly ping from the package maintainer.

This PR has been open since 2026-07-01 and CI is green on aarch64-darwin. It's a straightforward version bump (1.6.1 → 1.7.0) touching only `pkgs/by-name/ap/apfel-llm/package.nix`.

As with the previous PR (#531907), r-ryantm structurally cannot handle this package (`meta.platforms = [ "aarch64-darwin" ]` only — the bot's x86_64-linux worker refuses to evaluate it). Committer action is the only path forward.

Would any Darwin committer (@Br1ght0ne or anyone with bandwidth) be willing to take a look and merge if it looks good? CI is green and the change is minimal.

Thanks in advance!
