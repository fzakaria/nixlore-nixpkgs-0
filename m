From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: support extraInstallCommands with generic-extlinux-compatible
Date: Wed, 13 Aug 2025 22:01:06 +0000
Message-ID: <433128.c3185972285@nixpkgs.nixlore.dev>
In-Reply-To: <433128@nixpkgs.nixlore.dev>
References: <433128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433128#issuecomment-3185972285
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted `generic-extlinux-compatible` to have the same option provided by `systemd-boot` and `grub` because it's generally useful to be able to run arbitrary commands at that point -- for example, installing signed binaries.
