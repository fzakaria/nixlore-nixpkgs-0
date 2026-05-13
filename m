From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_4: 2.4.1 -> 2.4.2
Date: Wed, 13 May 2026 11:51:24 +0000
Message-ID: <519604.c4440642315@nixpkgs.nixlore.dev>
In-Reply-To: <519604@nixpkgs.nixlore.dev>
References: <519604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519604#issuecomment-4440642315
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this by increasing the kernelMinSupportedMajorMinor to 5.14

This is a breaking change and generally prohibited right now per the 26.05 release schedule.

> Or patch the kernel with [this commit](https://github.com/torvalds/linux/commit/d1d488d813703618f0dd93f0e4c4a05928114aa8) that introduced the function

This is not a Kernel bug, it is a ZFS bug. There’s already a pending patch in upstream ZFS, we can wait for that to at least be approved, merged, and pass upstream CI.
