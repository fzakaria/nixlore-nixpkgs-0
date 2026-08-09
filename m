From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heroic{,-unwrapped}: 2.22.0 -> 2.22.1; gogdl: 1.2.2 -> 1.3.0; legendary-gl: 0.20.34 -> 0.21.0; heroic-unwrapped.legendary: drop
Date: Sun, 09 Aug 2026 15:42:31 +0000
Message-ID: <550824.r4891754578@nixpkgs.nixlore.dev>
In-Reply-To: <550824@nixpkgs.nixlore.dev>
References: <550824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550824#pullrequestreview-4891754578
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks. I was working as on this well. There's a few changes that need to be made:

- They're using `legendary-gl` from [upstream now](https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/pull/5809), so we can delete the 'heroic-legendary' expression and use `legendary-gl` from nixpkgs.
- [Seems to be using Electron 43 now](https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/pull/5755). 

Here's a diff of my changes that you can apply at the root of nixpkgs clone. [heroic.patch](https://github.com/user-attachments/files/30875878/heroic.patch)

Everything seems to be working.
