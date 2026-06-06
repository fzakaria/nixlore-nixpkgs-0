From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcloud: fails to start on NixOS 26.05 with missing EGL libraries
Date: Sat, 06 Jun 2026 10:42:33 +0000
Message-ID: <528746.c4638277505@nixpkgs.nixlore.dev>
In-Reply-To: <528746@nixpkgs.nixlore.dev>
References: <528746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528746#issuecomment-4638277505
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, interesting - but starting pCloud from terminal works, right?

> [..] Gnome autostart breaks when path is updated with new NixOS build

You might have luck with https://nix-community.github.io/home-manager/options.xhtml#opt-xdg.autostart.entries (note it's home-manager, not something built into NixOS itself).
