From: "okt" <okt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: use blake2b instead of blake2b_generic for kernel 6.19+
Date: Tue, 23 Dec 2025 16:50:56 +0000
Message-ID: <473428.c3687310365@nixpkgs.nixlore.dev>
In-Reply-To: <473428@nixpkgs.nixlore.dev>
References: <473428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473428#issuecomment-3687310365
X-GitHub-Login: okt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the feedback and your deep dive into this! I've incorporated the changes - using algorithm names from btrfs softdeps instead of kernel module names.

Rebuilt, ran nixpkgs-review, ran the NixOS tests (systemd-initrd-btrfs-raid, swap-file-btrfs, bees), and I'm now running the new kernel on my build server.

Good to know about the 6.20 changes - once btrfs switches to library APIs, this module list becomes obsolete (but harmless). We can revisit removing it when 6.20 lands.
