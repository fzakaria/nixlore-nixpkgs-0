From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arch-install-scripts: 29 -> 31
Date: Thu, 02 Oct 2025 17:28:00 +0000
Message-ID: <447746.c3362279290@nixpkgs.nixlore.dev>
In-Reply-To: <447746@nixpkgs.nixlore.dev>
References: <447746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447746#issuecomment-3362279290
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The most-obvious thing I see is the hardcoded /bin/bash on line 97. Are you testing it on NixOS or with Nix on another Linux? I'd expect it to fail on NixOS.

The target root is non-NixOS. To chroot into NixOS, `nixos-enter` should be used instead of `arch-chroot`.
