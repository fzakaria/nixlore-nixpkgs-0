From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cage: fails to start mythtv
Date: Mon, 08 Dec 2025 08:46:45 +0000
Message-ID: <468366.c3625713138@nixpkgs.nixlore.dev>
In-Reply-To: <468366@nixpkgs.nixlore.dev>
References: <468366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468366#issuecomment-3625713138
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cage changed from version 0.2.0 to 0.2.1 in nixos 25.11.

The dependency on wlroots_0_18 changed to wlroots_0_19.

xwayland is 24.1.9 both in nixos 25.05 and nixos 25.11 - this doesn't mean there were no changes (I haven't compared the nix code), but suspect it is likely that there were no changes.

Wanted to try cage 0.2.0 in nixos 25.11, but it looked like that doesn't work with wlroots_0_19; and suspect trying to build with wlroots_0_18 may cause other problems because clients are compiled against newer wayland (I didn't exactly explore this too much).

Same thing with trying to build cage 0.2.1 against wlroots_0_18 - assuming that is supported.
