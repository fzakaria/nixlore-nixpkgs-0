From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/xdg/autostart: actually disable generation of autostart units"
Date: Wed, 24 Jun 2026 12:48:57 +0000
Message-ID: <533416.c4789450517@nixpkgs.nixlore.dev>
In-Reply-To: <533416@nixpkgs.nixlore.dev>
References: <533416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533416#issuecomment-4789450517
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `systemd-xdg-autostart-generator` is just one standard implementation of the XDG Autostart specification, not the only one. Desktop environments ship with their own implementations, and `dex` is another alternative. Given that, why would disabling systemd-xdg-autostart-generator equate to fully disabling XDG Autostart functionality?

Then the correct course of action would be to disable those implementations too where possible rather than reverting the disablement of this one. Feel free to PR.

Do DEs really still use their own autostart implementation these days? AFAIK they're transitioning away from their own user service managers to systemd everywhere else.
