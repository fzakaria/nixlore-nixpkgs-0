From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daqp: 0.9.1 -> 0.12.0
Date: Sun, 06 Dec 2026 05:13:38 +0000
Message-ID: <598208.patch.7da098242a32@nixpkgs.nixlore.dev>
In-Reply-To: <598208@nixpkgs.nixlore.dev>
References: <598208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598208/commits/7da098242a32f0a991d7c412adf0a177ee64a701
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daqp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/daqp/package.nix b/pkgs/by-name/da/daqp/package.nix
index 607d0ff217ea..f18fa77094a7 100644
--- a/pkgs/by-name/da/daqp/package.nix
+++ b/pkgs/by-name/da/daqp/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "daqp";
-  version = "0.9.1";
+  version = "0.12.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "darnstrom";
     repo = "daqp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ms+N/m33zqO0qgtQykOI++eCkDPf50qf8lbi+tO5ae0=";
+    hash = "sha256-vlO15bsU5UezbXVTxLFSQYvPkt+Zs85ktlVA8G6FMn8=";
   };
 
   nativeBuildInputs = [
