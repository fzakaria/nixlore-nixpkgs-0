From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] freerdp: 3.26.0 -> 3.27.1
Date: Sun, 21 Jun 2026 13:51:34 +0000
Message-ID: <533335.r4539788984@nixpkgs.nixlore.dev>
In-Reply-To: <533335@nixpkgs.nixlore.dev>
References: <533335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533335#pullrequestreview-4539788984
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good (builds failure are not related to this).

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533335 --additional-package freerdp.tests`
Commit: `3dc94b8ecad9090d18186d9b70010c62c3e44028`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- gnome-control-center
- phosh
- phosh-mobile-settings

  :white_check_mark: 15 packages built:

- brutespray
- crowbar
- freerdp
- gnome-remote-desktop (freerdp.tests.gnome-remote-desktop)
- remmina (freerdp.tests.remmina)
- gnome-connections
- gtk-frdp
- guacamole-server
- kdePackages.krdc
- kdePackages.krdp
- medusa
- weston
- winboat
- x11docker
- xwayland-run
