From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stremio-linux-shell: 1.0.2 -> 1.1.2; install more files
Date: Sat, 04 Jul 2026 16:24:44 +0000
Message-ID: <538322.c4883044471@nixpkgs.nixlore.dev>
In-Reply-To: <538322@nixpkgs.nixlore.dev>
References: <538322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538322#issuecomment-4883044471
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tested functionality, LGTM. maybe we can get a `commandLineArgs` argument so that we can disable the window decor and stuff?

Hmm, I'm not sure if nixpkgs is the right place to add this. Upstream recently added a setting that changes the window decoration to resemble that of KDE applications. Maybe they would be willing to also accept a feature that disables window decoration completely?

> edit: forgot to say, feel free to add me to maintainer list if you'd like. `lib.maintainers.fazzi`

Added. Thanks for the reviews!
