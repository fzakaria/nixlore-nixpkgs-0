From: "James Gallicchio" <JamesGallicchio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] p2pool: 4.14 -> 4.16
Date: Sun, 14 Jun 2026 19:41:37 +0000
Message-ID: <531766.patch.37d78567a5e3@nixpkgs.nixlore.dev>
In-Reply-To: <531766@nixpkgs.nixlore.dev>
References: <531766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531766/commits/37d78567a5e3dfd95db0e905b19dca7f73eddac4
X-GitHub-Login: JamesGallicchio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/p2/p2pool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/p2/p2pool/package.nix b/pkgs/by-name/p2/p2pool/package.nix
index 04a838876267..75c5a157647b 100644
--- a/pkgs/by-name/p2/p2pool/package.nix
+++ b/pkgs/by-name/p2/p2pool/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "p2pool";
-  version = "4.14";
+  version = "4.16";
 
   src = fetchFromGitHub {
     owner = "SChernykh";
     repo = "p2pool";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-osVzCx5h52qbSG4iwd3r7lsxtkqakGDJp6W3Xfs0t4E=";
+    hash = "sha256-PXJT+hFLD4LSy11/FvzDhi3RdsDYuzcxqr3nYn5XzDk=";
     fetchSubmodules = true;
   };
 
