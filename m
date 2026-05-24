From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-test-driver: drop unneeded qemu dep
Date: Sun, 24 May 2026 15:23:54 +0000
Message-ID: <523313.c4529148148@nixpkgs.nixlore.dev>
In-Reply-To: <523313@nixpkgs.nixlore.dev>
References: <523313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523313#issuecomment-4529148148
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ma27 i realized that we already have many tests that use qemu tools and these correctly use `nodes.machineName.config.virtualisation.qemu.package` (which is the approach i would generally suggest). only one systemd test had to be fixed from a broken state so that change is noisier than just fixing a path.
