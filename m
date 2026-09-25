From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx: add optional Metal support
Date: Fri, 25 Sep 2026 14:44:49 +0000
Message-ID: <557732.c5834316598@nixpkgs.nixlore.dev>
In-Reply-To: <557732@nixpkgs.nixlore.dev>
References: <557732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557732#issuecomment-5834316598
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should probably ping maintainers of the package so that they are aware of the PR. I just stumbled on it by chance while searching for https://github.com/NixOS/nixpkgs/pull/524484 that packages metal wheel.

---

My initial thought on this is that it's a no-go: this makes the build closure unfree and - worse - requires a manual download for Xcode. In contrast, the `-bin` package I linked to has no such problems and is free for redistribution. I will think on it a bit more, but that's my gut feeling we should rather go with a wheel build.
