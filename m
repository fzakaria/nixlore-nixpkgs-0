From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/eval/outpaths.nix: add executable bit
Date: Mon, 16 Feb 2026 23:35:16 +0000
Message-ID: <491208.patch.5712d1d0249c@nixpkgs.nixlore.dev>
In-Reply-To: <491208@nixpkgs.nixlore.dev>
References: <491208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491208/commits/5712d1d0249cfdd0cfb63e5756c2a4bb92cf13d1
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This file has a nix-shell shebang but was never made executable.
---
 ci/eval/outpaths.nix | 0
 1 file changed, 0 insertions(+), 0 deletions(-)
 mode change 100644 => 100755 ci/eval/outpaths.nix

diff --git a/ci/eval/outpaths.nix b/ci/eval/outpaths.nix
old mode 100644
new mode 100755
