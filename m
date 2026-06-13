From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libweaver: 0-unstable-2025-12-18 -> 0-unstable-2026-04-24
Date: Sat, 13 Jun 2026 18:37:46 +0000
Message-ID: <531436.patch.a86a0c68fb7e@nixpkgs.nixlore.dev>
In-Reply-To: <531436@nixpkgs.nixlore.dev>
References: <531436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531436/commits/a86a0c68fb7ee2adc9e1379ada1ebebb73389c5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libweaver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libweaver/package.nix b/pkgs/by-name/li/libweaver/package.nix
index 411d28cbf9e5..fe6d7a92c07e 100644
--- a/pkgs/by-name/li/libweaver/package.nix
+++ b/pkgs/by-name/li/libweaver/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libweaver";
-  version = "0-unstable-2025-12-18";
+  version = "0-unstable-2026-04-24";
 
   src = fetchFromGitHub {
     owner = "isledecomp";
     repo = "SIEdit";
-    rev = "2c32d65dbab577bf3a8701bc8bcae9034a7815d9";
-    hash = "sha256-qtE7c/LCQBhVWgbdmu4e5mCo+4Pz6QkAY29dHG/Fi/U=";
+    rev = "a08fbcb9a93b9029366eabe0f23d0279fb9f15b0";
+    hash = "sha256-8NTYeyEorQArzL5VFKYnRoaITK1+3S7RKy8aslxjLvk=";
   };
 
   strictDeps = true;
