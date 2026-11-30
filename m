From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdadm: resolve modprobe through its store path
Date: Mon, 30 Nov 2026 20:44:16 +0000
Message-ID: <594853.rc4745248123@nixpkgs.nixlore.dev>
In-Reply-To: <594853.patch.b0638ce2287f@nixpkgs.nixlore.dev>
References: <594853@nixpkgs.nixlore.dev> <594853.patch.b0638ce2287f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594853#discussion_r4745248123
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/swraid-stage2.nix b/nixos/tests/swraid-stage2.nix

Why not use `losetup` rather than actual disks? That way the "disks" also shouldn't be available to the initrd.
