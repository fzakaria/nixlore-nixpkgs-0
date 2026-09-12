From: "molitorclay" <molitorclay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: fix cross-compilation
Date: Sat, 12 Sep 2026 18:20:28 +0000
Message-ID: <562388.c5647796577@nixpkgs.nixlore.dev>
In-Reply-To: <562388@nixpkgs.nixlore.dev>
References: <562388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562388#issuecomment-5647796577
X-GitHub-Login: molitorclay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the feedback, reworked to use splicing. 
Verified native x86_64 as well as cross from x86_64-linux targeting riscv64 and aarch64-multiplatform. Verified `fish --version` in qemu for cross built binaries.
