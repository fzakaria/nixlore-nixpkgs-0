From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gnome: 49.4 -> 50.0
Date: Tue, 24 Mar 2026 23:45:35 +0000
Message-ID: <501286.c4122141368@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286#issuecomment-4122141368
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated my branch again (https://github.com/vitorpavani/nixpkgs/compare/928e31bd638557eaf24b66a6178c72bbe7dded0c...2f3bced2a942d4246b5a2c3ce1e39c68d2690a07), rebased on the current PR as of time of writing.
`gjs`'s `doCheck` is still turned off, but `nixosTests.gnome` passes again.

I'd share my builds via my binary cache but they're all aarch64-linux, I'm not aware of community caches for PRs targeting staging, but this is my first time trying to help out with a GNOME bump, so idk if that's something people do.
