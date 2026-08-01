From: "elliottslaughter" <elliottslaughter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terra: 1.2.0 -> 1.2.1, llvmPackages_18 -> llvmPackages_22
Date: Sat, 01 Aug 2026 06:09:43 +0000
Message-ID: <546690.c5150125127@nixpkgs.nixlore.dev>
In-Reply-To: <546690@nixpkgs.nixlore.dev>
References: <546690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546690#issuecomment-5150125127
X-GitHub-Login: elliottslaughter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Terra 1.2.1 is now released: https://github.com/terralang/terra/releases/tag/release-1.2.1

By the way, we have Terra on the full cartesian product of {Linux, macOS} x {x86-64, AArch64}, and our CI runs are all green, so I think you can re-enable that platform support if you want. For reasons I've never fully understood, Nix has struggled to keep the Mac builds enabled, but I've tested pretty extensively and things are working on my end.
