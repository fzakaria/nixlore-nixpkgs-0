From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] maintainers: `donteatoreo` -> `FlameFlag`, treewide: `donteatoreo` -> `FlameFlag`
Date: Wed, 20 Aug 2025 17:37:16 +0000
Message-ID: <435332.c3207427807@nixpkgs.nixlore.dev>
In-Reply-To: <435332@nixpkgs.nixlore.dev>
References: <435332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435332#issuecomment-3207427807
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conflict resolution is not clean, some additional changes sneaked in.

Also you're likely missing `pkgs/by-name/re/rewind-ai/package.nix`.

I think it makes sense to just run the "grep and replace" command again on this branch and not try to cherry-pick the exact commit.
