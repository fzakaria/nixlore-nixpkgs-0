From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csvlens: 0.12.0 -> 0.13.0
Date: Sat, 30 Aug 2025 01:46:40 +0000
Message-ID: <438470.patch.ce74b58b8f93@nixpkgs.nixlore.dev>
In-Reply-To: <438470@nixpkgs.nixlore.dev>
References: <438470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438470/commits/ce74b58b8f9338dff99372a40347ac909c88412f
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/YS-L/csvlens/compare/v0.12.0...v0.13.0

Changelog: https://github.com/YS-L/csvlens/blob/refs/tags/v0.13.0/CHANGELOG.md
---
 pkgs/by-name/cs/csvlens/package.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/cs/csvlens/package.nix b/pkgs/by-name/cs/csvlens/package.nix
index 8b291f0cfed3..d67ea6a249f4 100644
--- a/pkgs/by-name/cs/csvlens/package.nix
+++ b/pkgs/by-name/cs/csvlens/package.nix
@@ -2,30 +2,20 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  fetchpatch2,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "csvlens";
-  version = "0.12.0";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "YS-L";
     repo = "csvlens";
     tag = "v${version}";
-    hash = "sha256-kyUfpZaOpLP8nGrXH8t9cOutXFkZsmZnPmIu3t6uaWU=";
+    hash = "sha256-8NEZH+a1HBQ7lVcJlIEaeDjFU8c+4Zm6JOe0IiK0nIU=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      # https://github.com/YS-L/csvlens/pull/129
-      name = "fix-flaky-test.patch";
-      url = "https://github.com/YS-L/csvlens/commit/8544e9d4179eef10e8d1a625a41c0e1ef3eb188b.patch";
-      hash = "sha256-j02H+R14Hfm7ZEHFPRGqTY/GEzj5ETXp72kk7os9Zso=";
-    })
-  ];
-
-  cargoHash = "sha256-lr1pqFodqgsKHRFGonXj0nG4elomiSMETulBdCLMR3w=";
+  cargoHash = "sha256-ro+vlkuX2eZ6Sh8uW/0ZZJnl8YqW7Yij+6xneQMDpEQ=";
 
   meta = with lib; {
     description = "Command line csv viewer";
