From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_7.1.1_=E2=86=92_7.2.0?=
Date: Tue, 24 Feb 2026 21:56:00 +0000
Message-ID: <484525.c3954951617@nixpkgs.nixlore.dev>
In-Reply-To: <484525@nixpkgs.nixlore.dev>
References: <484525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484525#issuecomment-3954951617
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get llama.cpp working with the latest kernels ≥ 6.18.4 with a minimal set of ROCm 7.2 updates, and without crashes so far, using the following overlay:
https://github.com/nbp/gfx1151-bleeding-edge/blob/0322f6443767accfbe0d0f6baa21edf1e7ac5041/rocm-overlay.nix

This is not a proper fix, but a band-aid which disables LLVM features instead of updating it.
