From: "player131007" <player131007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot NixOS Live ISO image from GRUB
Date: Sat, 18 Jul 2026 22:40:28 +0000
Message-ID: <459766.c5013203450@nixpkgs.nixlore.dev>
In-Reply-To: <459766@nixpkgs.nixlore.dev>
References: <459766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459766#issuecomment-5013203450
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I can tell, the ISO's GRUB configuration should support loopback via findiso=, but the systemd initrd seems not to.

Yes, `findiso=` is intentionally not supported with systemd-initrd. (https://github.com/NixOS/nixpkgs/pull/291750)
