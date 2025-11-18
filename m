From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/orca: Screen reader on by default on non-GNOME desktops, cannot be disabled
Date: Tue, 18 Nov 2025 18:28:31 +0000
Message-ID: <462935.c3549030197@nixpkgs.nixlore.dev>
In-Reply-To: <462935@nixpkgs.nixlore.dev>
References: <462935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462935#issuecomment-3549030197
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd open a PR to partially undo the last commit, but I have not tested this on GNOME yet and have a suspicion this might be related to changes in the latest GNOME. Anyone have any insight into that? For what it's worth, orca works in both KDE and COSMIC as before with ```systemd.user.services.orca.wantedBy = lib.mkForce []```.
