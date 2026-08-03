From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyatspi: 2.58.1 -> 2.58.2
Date: Mon, 03 Aug 2026 19:34:31 +0000
Message-ID: <548399.r4847891069@nixpkgs.nixlore.dev>
In-Reply-To: <548399@nixpkgs.nixlore.dev>
References: <548399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548399#pullrequestreview-4847891069
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, didn't mean to post the nixpkgs-review result this early.

Upstream diff: https://gitlab.gnome.org/GNOME/pyatspi2/-/compare/2.58.1...2.58.2

Please update the commit message and PR title to `python3Packages.pyatspi: 2.58.1 -> 2.58.2` as per the [Python contributing guidelines](https://nixos.org/manual/nixpkgs/unstable/#contributing-guidelines). `pythonPackages` is dead. Otherwise LGTM.

There's a bunch of cleanup we could do here from a `buildPythonPackage` perspective (I'm relatively active in that ecosystem), but that would be unrelated to this change, so I won't bother for this update.

Should we add the GNOME team to `meta.teams` of this package?
