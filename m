From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dopamine: respect NIXOS_OZONE_WL
Date: Sat, 15 Nov 2025 21:10:31 +0000
Message-ID: <460013.c3536893211@nixpkgs.nixlore.dev>
In-Reply-To: <460013@nixpkgs.nixlore.dev>
References: <460013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460013#issuecomment-3536893211
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found a bug, wayland seems to not be able to find the desktop file therefore causing the icons to default to the generic wayland icons.

This seems to be an upstream bug, will open a pr for this.
