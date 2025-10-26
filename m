From: "gfriloux" <gfriloux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-single-disk-zfs-image.nix: Unable to build image - Kernel module 9p missing
Date: Sun, 26 Oct 2025 09:39:19 +0000
Message-ID: <455144.c3448274099@nixpkgs.nixlore.dev>
In-Reply-To: <455144@nixpkgs.nixlore.dev>
References: <455144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455144#issuecomment-3448274099
X-GitHub-Login: gfriloux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @spiage,

Thx for helping on my issue!

I did actually read this wiki page, I also have my PC installed with ZFS on root actually.
I may be wrong but I don't see anywhere something about this `9p` module, which is unrelated with `ZFS`, but would be used in this case to transfert files between host and generated VM file.

It seems to me that provided kernels does not build with this module enabled, which leads me to the point:
1/ Either `make-single-disk-zfs-image.nix` should not declare `9p` as a needed kernel module.
2/ Either `make-single-disk-zfs-image.nix` should declare everything needed to end up with a kernel having `9p`.

I tried various versions of the kernel without any success.
