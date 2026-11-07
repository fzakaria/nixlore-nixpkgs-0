From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] Revert "release-small: skip the gcc-stage-Compare test temporarily"
Date: Sat, 07 Nov 2026 14:47:17 +0000
Message-ID: <584522.patch.55e01603c2c6@nixpkgs.nixlore.dev>
In-Reply-To: <584522@nixpkgs.nixlore.dev>
References: <584522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584522/commits/55e01603c2c63dccffd6ca6aec43177612c17fa7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f3ac88d1a978a0607b90bd726f11765cd7223631.
---
 nixos/release-small.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index 49c97c76f34d..8db36109abf7 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -169,8 +169,7 @@ rec {
           "nixos.tests.simple-container"
           "nixos.tests.simple-vm"
           "nixpkgs.jdk"
-          # FIXME: omitted just temporarily
-          #"nixpkgs.tests.stdenv.tests-stdenv-gcc-stageCompare"
+          "nixpkgs.tests.stdenv.tests-stdenv-gcc-stageCompare"
           "nixpkgs.opensshTest"
         ])
       ];
