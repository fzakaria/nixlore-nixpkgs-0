From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profile-sync-daemon: 6.50 -> 7.00
Date: Mon, 27 Apr 2026 05:31:24 +0000
Message-ID: <500548.c4324409066@nixpkgs.nixlore.dev>
In-Reply-To: <500548@nixpkgs.nixlore.dev>
References: <500548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500548#issuecomment-4324409066
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's 7.03 will you be looking into any changes needed for that version update? 

Looks like the upstream [systemd services](https://github.com/graysky2/profile-sync-daemon/tree/master/init) are now different to those found in `nixos/modules/services/desktops/profile-sync-daemon.nix`, some tweaks may be needed to the module.
