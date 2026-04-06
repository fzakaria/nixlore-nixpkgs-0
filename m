From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dvdisaster: 0.79.10-pl5 -> 0.79.10-pl6
Date: Mon, 06 Apr 2026 20:46:26 +0000
Message-ID: <507377.patch.a1e681113934@nixpkgs.nixlore.dev>
In-Reply-To: <507377@nixpkgs.nixlore.dev>
References: <507377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507377/commits/a1e6811139347628cd1177535c702fc2a7b7e9c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dv/dvdisaster/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dv/dvdisaster/package.nix b/pkgs/by-name/dv/dvdisaster/package.nix
index e68dfba2d32c..55881bdbea47 100644
--- a/pkgs/by-name/dv/dvdisaster/package.nix
+++ b/pkgs/by-name/dv/dvdisaster/package.nix
@@ -14,13 +14,13 @@
 stdenv.mkDerivation (finalAttrs: {
 
   pname = "dvdisaster";
-  version = "0.79.10-pl5";
+  version = "0.79.10-pl6";
 
   src = fetchFromGitHub {
     owner = "speed47";
     repo = "dvdisaster";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lWvZDB08lZb87l4oEbrdtc6Me4mWHiW3DFNXYoYR3a0=";
+    hash = "sha256-yQldvTvmbZgIOLKzdubd1zomSRKvAkTnS6hpEYWPr8A=";
   };
 
   nativeBuildInputs = [
