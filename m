From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: prefer `makeSearchPathOutput` over `symlinkJoin` for `separateDebugInfo`
Date: Fri, 29 Aug 2025 15:54:48 +0000
Message-ID: <437596.c3237506203@nixpkgs.nixlore.dev>
In-Reply-To: <437596@nixpkgs.nixlore.dev>
References: <437596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437596#issuecomment-3237506203
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > It might be worth adding that trying to actually build this devShell fails with the `ncurses` build failing because I'm running into #387912. We might want to come up with a different example if that's deemed important.

FYI, I'm trying to address the actual issue with `ncurses` in https://github.com/NixOS/nixpkgs/pull/438291.
