From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Sat, 21 Nov 2026 12:59:00 +0000
Message-ID: <589625.rc4652581623@nixpkgs.nixlore.dev>
In-Reply-To: <589625.rc4646931231@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev> <589625.rc4646931231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#discussion_r4652581623
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -22,11 +23,6 @@ let
>      destination = "/etc/udev/hwdb.d/99-local.hwdb";
>    };

That's writing to a different directory, `/etc/udev/hwdb.d`, so it should probably be done separately. "While we're at it" has a tendency to increase the time to merge exponentially.
