From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-poral: remove broken NIX_XDG_DESKTOP_PORTAL_DIR patch
Date: Thu, 23 Jul 2026 07:18:36 +0000
Message-ID: <529088.rc3636255731@nixpkgs.nixlore.dev>
In-Reply-To: <529088.patch.b98f9d835278@nixpkgs.nixlore.dev>
References: <529088@nixpkgs.nixlore.dev> <529088.patch.b98f9d835278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529088#discussion_r3636255731
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md

Though could you please include the relevant context in the commit message itself?

Namely, that it was made redundant by the support for XDG_DATA_DIRS introduced in 1.20.1 (https://github.com/flatpak/xdg-desktop-portal/commit/bb37e260db3f91b93227cb559745468922ca29fd, https://github.com/NixOS/nixpkgs/commit/1b2f0d579db076f383e6294f40c7f201dcde1f6c).

Also I would not call the patch broken, at most `NIX_XDG_DESKTOP_PORTAL_DIR` does not compose well. But it still serves its purpose in NixOS.

**Edit:** Also you are missing t in the package name in the commit message.
