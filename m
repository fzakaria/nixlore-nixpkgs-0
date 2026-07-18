From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] disorderfs: 0.6.2 -> 0.7.0
Date: Sat, 18 Jul 2026 01:58:00 +0000
Message-ID: <543099.patch.cbd555b0e11a@nixpkgs.nixlore.dev>
In-Reply-To: <543099@nixpkgs.nixlore.dev>
References: <543099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543099/commits/cbd555b0e11a8c8e4d9bd938269a1ad0620d7786
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/disorderfs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/disorderfs/package.nix b/pkgs/by-name/di/disorderfs/package.nix
index 722c5ed52d5a..c1517d9f43cd 100644
--- a/pkgs/by-name/di/disorderfs/package.nix
+++ b/pkgs/by-name/di/disorderfs/package.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "disorderfs";
-  version = "0.6.2";
+  version = "0.7.0";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "reproducible-builds";
     repo = "disorderfs";
     tag = finalAttrs.version;
-    hash = "sha256-1ehGbNYbOewnDrQ1JhozKMvfVaCH7sDCxrD0dvwAfw0=";
+    hash = "sha256-5eW5/fZesRvgXUANtbDCTDHiBvFiTQ32BPJSqoW/yYc=";
   };
 
   nativeBuildInputs = [
