From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell 50: dbus-broker-launch errors "Ignoring duplicate name X in service file Y"
Date: Mon, 25 May 2026 18:48:55 +0000
Message-ID: <524126.c4536468983@nixpkgs.nixlore.dev>
In-Reply-To: <524126@nixpkgs.nixlore.dev>
References: <524126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524126#issuecomment-4536468983
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Known issue. Check the linked issue. TL;DR is that service files are loaded multiple times, which doesn't cause any issues, and the previous dbus implementation just ignored the duplicate names, but dbus-broker prints these errors.
They are harmless, you can just ignore them.
