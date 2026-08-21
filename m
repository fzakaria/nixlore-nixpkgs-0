From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwise: 0.50 -> 0.70
Date: Fri, 21 Aug 2026 22:30:36 +0000
Message-ID: <555223.patch.b9cda9f12681@nixpkgs.nixlore.dev>
In-Reply-To: <555223@nixpkgs.nixlore.dev>
References: <555223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555223/commits/b9cda9f1268112410fb5b71ba80d79be06e208f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwise/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitwise/package.nix b/pkgs/by-name/bi/bitwise/package.nix
index d21048103220..ce4781cd4361 100644
--- a/pkgs/by-name/bi/bitwise/package.nix
+++ b/pkgs/by-name/bi/bitwise/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bitwise";
-  version = "0.50";
+  version = "0.70";
 
   src = fetchFromGitHub {
     owner = "mellowcandle";
     repo = "bitwise";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-x+ky1X0c0bQZnkNvNNuXN2BoMDtDSCt/8dBAG92jCCQ=";
+    sha256 = "sha256-UJHgW89VXMNuqxSncI7Di0GzrMShBLWGx2mDOVZkIxc=";
   };
 
   buildInputs = [
