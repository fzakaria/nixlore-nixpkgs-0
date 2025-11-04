From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joplin-cli: migrate from nodePackages
Date: Tue, 04 Nov 2025 19:13:59 +0000
Message-ID: <457963.r3418240654@nixpkgs.nixlore.dev>
In-Reply-To: <457963@nixpkgs.nixlore.dev>
References: <457963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457963#pullrequestreview-3418240654
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good overall, builds and works for me. +1 for calling it `joplin-cli`.

Maybe some parts of this could be shared with `joplin-desktop`? Everything before buildPhase seems to be the same. Dependency installation could also be shared, it seems to just be using `joplin` vs `@joplin/app-desktop` workspaces.
