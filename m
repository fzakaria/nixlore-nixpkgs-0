From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warp-plus: 1.2.6-unstable-2025-10-28 -> 1.2.6-unstable-2025-11-17
Date: Wed, 19 Nov 2025 01:58:30 +0000
Message-ID: <463062.patch.866938344d4c@nixpkgs.nixlore.dev>
In-Reply-To: <463062@nixpkgs.nixlore.dev>
References: <463062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463062/commits/866938344d4cc44bbdcd0e4b0219c53815aa80ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warp-plus/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wa/warp-plus/package.nix b/pkgs/by-name/wa/warp-plus/package.nix
index 306d24e41939..92d1ec98ffec 100644
--- a/pkgs/by-name/wa/warp-plus/package.nix
+++ b/pkgs/by-name/wa/warp-plus/package.nix
@@ -11,16 +11,16 @@
 # error tls.ConnectionState: struct field count mismatch: 17 vs 16
 buildGo124Module (finalAttrs: {
   pname = "warp-plus";
-  version = "1.2.6-unstable-2025-10-28";
+  version = "1.2.6-unstable-2025-11-17";
 
   src = fetchFromGitHub {
     owner = "bepass-org";
     repo = "warp-plus";
-    rev = "3653f7519d2a08a36222accff6899522bb8b03d0";
-    hash = "sha256-T0YTxQ7iciv5i7lw+bU00B6iYquzBwzYkAlOGZiKeWc=";
+    rev = "f70ea7e4f193717c73f9a4357cbc98d6944b36bb";
+    hash = "sha256-5H0iF+dc+3qQrFCPiaBxHMSoHsmciKvwX1SJX7TMjeE=";
   };
 
-  vendorHash = "sha256-GmxiQk50iQoH2J/qUVvl9RBz6aIQp8RURqTzrl6NdCY=";
+  vendorHash = "sha256-FqyNjnCoeOCraVv9WhQIw+PxrJVfOu2dAnINi++nsW4=";
 
   ldflags = [
     "-s"
