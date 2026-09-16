From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic-unwrapped: 2.22.1 -> 2.22.3; add updateScript, drop upstreamed patch
Date: Wed, 16 Sep 2026 13:20:26 +0000
Message-ID: <563635.c5698138739@nixpkgs.nixlore.dev>
In-Reply-To: <563635@nixpkgs.nixlore.dev>
References: <563635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563635#issuecomment-5698138739
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you determine what was going on with your game? looks like there was quite a big change with how games are launched in this point release... [Heroic-Games-Launcher/HeroicGamesLauncher#5832](https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/pull/5832)

Not yet, but I imagine it's exactly this change. I'll test from a fresh state. If others could confirm the same behavior, that'd help as well. I use `proton-cachyos` from ProtonPlus and overlay `umu-launcher` from the upstream repo.
