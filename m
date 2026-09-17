From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: BTRFS, failures writing large files, "read only filesytem" or "no space left on device
Date: Thu, 17 Sep 2026 21:45:43 +0000
Message-ID: <558898.c5721663158@nixpkgs.nixlore.dev>
In-Reply-To: <558898@nixpkgs.nixlore.dev>
References: <558898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558898#issuecomment-5721663158
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not likely to be a nixos/nixpkgs issue, btrfs is known to have issues reporting accurate free space numbers and operating at high disk utilisation. Try `sudo btrfs filesystem usage /` (or wherever your filesystem is mounted) for more accurate numbers than `df`.
