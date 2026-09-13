From: "MorsMortium" <MorsMortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-nocsd: create package and add mrbananaegg as maintainer
Date: Sun, 13 Sep 2026 21:55:49 +0000
Message-ID: <492094.c5656420875@nixpkgs.nixlore.dev>
In-Reply-To: <492094@nixpkgs.nixlore.dev>
References: <492094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492094#issuecomment-5656420875
X-GitHub-Login: MorsMortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is now version 4.8
And since no longer linking any libraries some other nix packages had to add fixes:
https://github.com/euvlok/euvlok/commit/0ead3e65403b279ef4ae5d3f422a6941b2733700
https://github.com/lsdhophora/Nixos_Configuration/commit/c816cb19fa55fe9020d3df179185cb00ca55790f
Not sure which is correct, but make sure GTK3, GTK4 and programs not linking any glib libraries all work
