From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openrazer: 3.12.2 -> 3.12.3
Date: Mon, 25 May 2026 10:04:32 +0000
Message-ID: <523308.r4355843886@nixpkgs.nixlore.dev>
In-Reply-To: <523308@nixpkgs.nixlore.dev>
References: <523308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523308#pullrequestreview-4355843886
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream changelog: https://github.com/openrazer/openrazer/releases/tag/v3.12.3
Upstream diff: https://github.com/openrazer/openrazer/compare/v3.12.2...v3.12.3

- PR diff LGTM
- This fixes the build of the openrazer driver with Linux 6.18.33 and 7.0.10
- Verified that all of `linuxKernel.packages.linux_{6_18,7_0}.openrazer` build on `x86_64-linux` (rebased on 170e319c435f5e7f3b697fa3581ae78590ae4682 to get the new kernels)
- CI failures look unrelated

Hydra (6.18): https://hydra.nixos.org/build/329746187
Hydra (7.0): https://hydra.nixos.org/build/329746608
ZHF: https://github.com/NixOS/nixpkgs/issues/516381

Reviewed-by: thunze <thunze@users.noreply.github.com>
