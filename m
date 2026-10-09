From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchPnpmDeps: fetch all deps on pnpm 12.7+
Date: Fri, 09 Oct 2026 18:24:09 +0000
Message-ID: <572207.c6086804902@nixpkgs.nixlore.dev>
In-Reply-To: <572207@nixpkgs.nixlore.dev>
References: <572207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572207#issuecomment-6086804902
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `authelia-deps` test is also heavy for a fetcher test. A small lockfile in `pkgs/test/pnpm` with a single optional dependency for a platform nixpkgs doesn't build on would catch the same regression on every builder at a fraction of the cost.

I mainly wanted to avoid committing a large lockfile here so I picked a package that was affected by this regression. Do you have a suggestion for an out-of-tree package that exhibits the same problem that isn't too big?
