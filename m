From: "moversity" <moversity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_4: 2.4.1 -> 2.4.2
Date: Wed, 13 May 2026 08:44:47 +0000
Message-ID: <519604.c4439040349@nixpkgs.nixlore.dev>
In-Reply-To: <519604@nixpkgs.nixlore.dev>
References: <519604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519604#issuecomment-4439040349
X-GitHub-Login: moversity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matdibu thanks for looking into it! I wonder if we should handle this by increasing the `kernelMinSupportedMajorMinor` to 5.14 then with a patch in the source so the compatibility check runs through?  Or patch the kernel with [this commit](https://github.com/torvalds/linux/commit/d1d488d813703618f0dd93f0e4c4a05928114aa8) that introduced the function? There shouldn't be any regressions, right?

The unavailability of zfs in a version that's officially deemed compatible with 7.0 is blocking kernel 7 adoption, after all.
