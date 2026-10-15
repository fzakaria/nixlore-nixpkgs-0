From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 26.08 -> 26.09.3
Date: Thu, 15 Oct 2026 14:53:48 +0000
Message-ID: <573799.c6195035736@nixpkgs.nixlore.dev>
In-Reply-To: <573799@nixpkgs.nixlore.dev>
References: <573799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573799#issuecomment-6195035736
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like the interface scaling is broken under wayland (hyprland). Maybe not only wayland. Changing the "User interface size" in preferences does nothing for me.

This happened for me too, but I think it might be an upstream regression? It happened with the latest flatpak as well last I tried it. As a workaround, setting the `QT_SCALE_FACTOR` environment variable worked for me, e.g. `QT_SCALE_FACTOR=1.5` for 150%
