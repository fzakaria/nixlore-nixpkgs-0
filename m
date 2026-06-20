From: "bohanubis" <bohanubis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbfc-linux: 0.3.19 -> 0.5.2
Date: Sat, 20 Jun 2026 21:36:08 +0000
Message-ID: <533449.c4760055568@nixpkgs.nixlore.dev>
In-Reply-To: <533449@nixpkgs.nixlore.dev>
References: <533449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533449#issuecomment-4760055568
X-GitHub-Login: bohanubis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1 _ I didn't understand the diffrence my bad
2_ I was trying a bunch of stuff and trying to understand how stuff works
and when I read this
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/top-level/all-packages.nix#L273
and how it works I was like I can do this and without getting libtool and gettext
and it wasn't that hard tbh
3_ didn't check cause I wasn't aware
4_ I think I did it right

also I'm pretty sure acpi_call is a dependency of nbfc-linux
how to add it ??
or at least tell the user that he should install acpi_call for nbfc to work correctly and let him add it to his config manually
https://github.com/user-attachments/assets/25098f1c-3380-405d-9961-22f29afd2d62
https://github.com/nbfc-linux/nbfc-linux/blob/main/README.md
https://github.com/nbfc-linux/nbfc-linux/blob/83b74c0fff49eb409f5518fc6d04491afbebdcf9/pkgbuilds/nbfc-linux/PKGBUILD#L13
