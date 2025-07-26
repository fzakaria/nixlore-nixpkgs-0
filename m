From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ryujinx: remove; ryubing: remove
Date: Sat, 26 Jul 2025 22:53:05 +0000
Message-ID: <425950.c3123492347@nixpkgs.nixlore.dev>
In-Reply-To: <425950@nixpkgs.nixlore.dev>
References: <425950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425950#issuecomment-3123492347
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Responding to @06kellyjac

> It's still packaged in other repos/distros,

- https://repology.org/project/ryujinx/versions

The other GNU/Linux distributions listed here are the AUR (which points to Ryubing) and Solus which points to the archived version we have. So to say it's still packaged in other repos is misleading. Comparing this with Dolphin Emulator is a night and day difference:

- https://repology.org/project/dolphin-emu/versions

Flathub also [lists](https://flathub.org/apps/io.github.ryubing.Ryujinx) Ryubing but it is an unverified flatpak and Flathub isn't the greatest legal model for app distribution (many proprietary applications are distributed there with unclear agreements/no consent from their copyright holders).

> and Valve was hit with virtually the same DMCA notice

- https://dolphin-emu.org/blog/2023/07/20/what-happened-to-dolphin-on-steam/

The statement given to the dolphin folks was that they needed approval from Nintendo in order to proceed. This feels too different to our situation, where we (nixpkgs) hosted on GitHub are hosting scripts to obtain Ryujinx and also cache binaries in Hydra. AFAIK, we do not have any approval from Nintendo to distribute binaries of Ryujinx anyway.

> Ryubing/Ryujinx require validation that you own a modded switch with access to "your own" unique prod keys before answering any support questions in their help channel on discord, which I consider to be a good method of combating piracy.

Ryujinx sources were still removed off of GitHub. Even if the emulation project stays above aboard and discourages violating copyright law, that didn't seem to affect Nintendo in any way. Maybe if nixpkgs wasn't hosted on GitHub then I wouldn't be as worried about this issue but we are and we are under the whim of GitHub as its guest.
