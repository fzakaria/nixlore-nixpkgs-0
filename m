From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/network-interfaces: remove network-setup"
Date: Mon, 13 Apr 2026 06:18:43 +0000
Message-ID: <509378.c4234251130@nixpkgs.nixlore.dev>
In-Reply-To: <509378@nixpkgs.nixlore.dev>
References: <509378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509378#issuecomment-4234251130
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From `systemd.device(5)`:

> Device units will be reloaded by systemd whenever the corresponding device generates a "changed"

Maybe we could put something like `udevadm trigger` after the stage-2 units are loaded?
