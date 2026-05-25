From: "brokenglasszero" <brokenglasszero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: fails to launch
Date: Mon, 25 May 2026 01:37:38 +0000
Message-ID: <523427.c4530900275@nixpkgs.nixlore.dev>
In-Reply-To: <523427@nixpkgs.nixlore.dev>
References: <523427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523427#issuecomment-4530900275
X-GitHub-Login: brokenglasszero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the issue I am seeing with running steam from my hyprland instance is that the .desktop file for steam is calling bwrap still as if I use the DMS function to run steam in a terminal window, it pops up complaining about bwrap, but if I just directly run steam in a terminal, it works fine.
