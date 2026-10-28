From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtklock-userinfo-module: 4.0.1 -> 5.0.1
Date: Wed, 28 Oct 2026 01:38:07 +0000
Message-ID: <579886.patch.f5cc8276c8c9@nixpkgs.nixlore.dev>
In-Reply-To: <579886@nixpkgs.nixlore.dev>
References: <579886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579886/commits/f5cc8276c8c95ff481e3aa79f82a57268fbc0207
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtklock-userinfo-module/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtklock-userinfo-module/package.nix b/pkgs/by-name/gt/gtklock-userinfo-module/package.nix
index ff02d4f3766d..1f6a2278f913 100644
--- a/pkgs/by-name/gt/gtklock-userinfo-module/package.nix
+++ b/pkgs/by-name/gt/gtklock-userinfo-module/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtklock-userinfo-module";
-  version = "4.0.1";
+  version = "5.0.1";
 
   src = fetchFromGitHub {
     owner = "jovanlanik";
     repo = "gtklock-userinfo-module";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-4k50UBy3FplTL0/utFQ7tKi0eGofmgXr1iFVTN/SGok=";
+    hash = "sha256-RoXT3y0Ilz3xYHMGRgNZwGzCNZskPBqWIi7txLPSWY0=";
   };
 
   nativeBuildInputs = [
