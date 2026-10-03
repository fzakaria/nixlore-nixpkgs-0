From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.aotriton: 0.11.1b -> 0.12b (fix rocm torch builds)
Date: Sat, 03 Oct 2026 12:05:51 +0000
Message-ID: <562330.c5968990070@nixpkgs.nixlore.dev>
In-Reply-To: <562330@nixpkgs.nixlore.dev>
References: <562330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562330#issuecomment-5968990070
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fully built `pkgsRocm.python3Packages.torch` based on staging from yesterday + https://github.com/NixOS/nixpkgs/pull/568812. Currently checking `torchadio` and `torchcodec` if either still fails to build I'll open new build failures after this merges to master.

PR updated and is now pointed at master.
