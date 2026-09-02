From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abseil-cpp: 20260107.1 -> 20260817.0
Date: Wed, 02 Sep 2026 12:37:26 +0000
Message-ID: <559122.patch.2ad46cfb9595@nixpkgs.nixlore.dev>
In-Reply-To: <559122@nixpkgs.nixlore.dev>
References: <559122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559122/commits/2ad46cfb959555317d535df064dcdcf13674d02b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/abseil/abseil-cpp/compare/20260107.1...20260817.0

Changelogs:
- https://github.com/abseil/abseil-cpp/releases/tag/20260526.0
- https://github.com/abseil/abseil-cpp/releases/tag/20260817.0
---
 pkgs/by-name/ab/abseil-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ab/abseil-cpp/package.nix b/pkgs/by-name/ab/abseil-cpp/package.nix
index 61e67450c68b..c5dd8cc0b6c6 100644
--- a/pkgs/by-name/ab/abseil-cpp/package.nix
+++ b/pkgs/by-name/ab/abseil-cpp/package.nix
@@ -6,7 +6,7 @@
 # required LTS branch, leaving `abseil-cpp` as an alias.
 
 {
-  abseil-cpp_202601,
+  abseil-cpp_202608,
   cxxStandard ? null,
 }:
-abseil-cpp_202601.override { inherit cxxStandard; }
+abseil-cpp_202608.override { inherit cxxStandard; }
