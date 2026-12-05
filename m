From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-${version}-modules: postBuild doesn't handle monolithic kernels correctly
Date: Sat, 05 Dec 2026 17:25:49 +0000
Message-ID: <598031.c7442150080@nixpkgs.nixlore.dev>
In-Reply-To: <598031@nixpkgs.nixlore.dev>
References: <598031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598031#issuecomment-7442150080
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to be very clear that the kernel configuration embedded in the minimal reproducer is _not_ intended to be a useful kernel configuration for any purpose other than reproducing this bug.  The kernel configuration I'm actually _using_, that tripped the bug, can be seen here: <https://git.sr.ht/~zackw/server-configs/tree/nix-and-guix/item/nix/kernel/minimal-x86-kvm-guest.kconf>.  They both have `CONFIG_MODULES=n`, and I believe that is the only kernel configuration setting relevant to whether the bug happens.
