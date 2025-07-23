From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: 11.5-unstable-2025-07-14 -> 11.5-unstable-2025-07-22
Date: Wed, 23 Jul 2025 01:27:01 +0000
Message-ID: <427619.patch.9e1b1e5d43f2@nixpkgs.nixlore.dev>
In-Reply-To: <427619@nixpkgs.nixlore.dev>
References: <427619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427619/commits/9e1b1e5d43f28bba2dc550b7d515166cfd1c8e7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index 4d6ee771f7b8..a47d6d75521a 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -19,14 +19,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s7";
-  version = "11.5-unstable-2025-07-14";
+  version = "11.5-unstable-2025-07-22";
 
   src = fetchFromGitLab {
     domain = "cm-gitlab.stanford.edu";
     owner = "bil";
     repo = "s7";
-    rev = "df56e55d023d0ed9c5be5a4fb6cd7a7f4cbc22fe";
-    hash = "sha256-iFOT7tTCTxOmLKj11NFTJ87ybE7XvLpRVQZgBTEjMbQ=";
+    rev = "03939f855e15f84f9113a92271cdfa0a09b28a67";
+    hash = "sha256-n6Uattns9TxXRi1lz/adexa13nlYXSp0usTT9uZ47JY=";
   };
 
   buildInputs = [
