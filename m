From: "elmarx" <elmarx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stage-1: failed to boot system with zfs root
Date: Tue, 04 Nov 2025 21:17:49 +0000
Message-ID: <457782.c3488047608@nixpkgs.nixlore.dev>
In-Reply-To: <457782@nixpkgs.nixlore.dev>
References: <457782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457782#issuecomment-3488047608
X-GitHub-Login: elmarx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue and compared to a system set up with disko.

Adding `options = [ "zfsutil" ];` to the `fileSystems` entry with `fsType = "zfs"` fixes it for me without setting any mountpoint to legacy.
