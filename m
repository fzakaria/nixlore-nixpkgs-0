From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/eval/outpaths.nix: add executable bit
Date: Tue, 17 Feb 2026 00:07:25 +0000
Message-ID: <491214.patch.79839b7c422b@nixpkgs.nixlore.dev>
In-Reply-To: <491214@nixpkgs.nixlore.dev>
References: <491214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491214/commits/79839b7c422b310b75130e4e9a072c0ba04a9320
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This file has a nix-shell shebang but was never made executable.

(cherry picked from commit 5712d1d0249cfdd0cfb63e5756c2a4bb92cf13d1)
---
 ci/eval/outpaths.nix | 0
 1 file changed, 0 insertions(+), 0 deletions(-)
 mode change 100644 => 100755 ci/eval/outpaths.nix

diff --git a/ci/eval/outpaths.nix b/ci/eval/outpaths.nix
old mode 100644
new mode 100755
