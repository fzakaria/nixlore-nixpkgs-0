From: "sgsunder" <sgsunder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: fails to launch
Date: Tue, 26 May 2026 01:23:52 +0000
Message-ID: <523427.c4538802023@nixpkgs.nixlore.dev>
In-Reply-To: <523427@nixpkgs.nixlore.dev>
References: <523427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523427#issuecomment-4538802023
X-GitHub-Login: sgsunder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, all I had to do was set `programs.gamescope.capSysNice = false;` to fix this. I was able to leave `programs.steam.gamescopeSession.enable = true;`.

All three methods of launching (`steam` in terminal, .desktop file in GNOME 50, and the gamescope session) worked.
