From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libweaver: 0-unstable-2025-12-18 -> 0-unstable-2026-07-25
Date: Mon, 22 Jun 2026 11:05:40 +0000
Message-ID: <534215.patch.43e97ede9f30@nixpkgs.nixlore.dev>
In-Reply-To: <534215@nixpkgs.nixlore.dev>
References: <534215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534215/commits/43e97ede9f30d94f3bfad2bf14949de84eaa2dd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libweaver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libweaver/package.nix b/pkgs/by-name/li/libweaver/package.nix
index 411d28cbf9e5..575cbf400b18 100644
--- a/pkgs/by-name/li/libweaver/package.nix
+++ b/pkgs/by-name/li/libweaver/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libweaver";
-  version = "0-unstable-2025-12-18";
+  version = "0-unstable-2026-07-25";
 
   src = fetchFromGitHub {
     owner = "isledecomp";
     repo = "SIEdit";
-    rev = "2c32d65dbab577bf3a8701bc8bcae9034a7815d9";
-    hash = "sha256-qtE7c/LCQBhVWgbdmu4e5mCo+4Pz6QkAY29dHG/Fi/U=";
+    rev = "abb6d47139d7a03c5c1bad9b89e2267849e27904";
+    hash = "sha256-T+w8aR/W19bVsK+cFWZpbB4uhPcE27Yz2yMbhzzMNnA=";
   };
 
   strictDeps = true;
