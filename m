From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 261.3 -> 262
Date: Sat, 26 Sep 2026 16:54:02 +0000
Message-ID: <559244.c5848078337@nixpkgs.nixlore.dev>
In-Reply-To: <559244@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244#issuecomment-5848078337
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd-sysupdate.{service,timer}` are now aliases for `systemd-sysupdate-update.{service,timer}`, but the NixOS module doesn't install them. Same with `systemd-udevd-control.socket` and `systemd-udevd-varlink.socket`.

I guess you might classify those as NixOS module issues? Maybe a follow-up is the right place.
