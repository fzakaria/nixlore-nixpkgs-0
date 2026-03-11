From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powerstat: 0.04.05 -> 0.04.06
Date: Wed, 11 Mar 2026 06:47:54 +0000
Message-ID: <498739.patch.f8cab899009e@nixpkgs.nixlore.dev>
In-Reply-To: <498739@nixpkgs.nixlore.dev>
References: <498739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498739/commits/f8cab899009e6a67c855b5d2c2fdcaa8100e7549
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powerstat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/powerstat/package.nix b/pkgs/by-name/po/powerstat/package.nix
index ec01a9c0be9d..ee3df9296f76 100644
--- a/pkgs/by-name/po/powerstat/package.nix
+++ b/pkgs/by-name/po/powerstat/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "powerstat";
-  version = "0.04.05";
+  version = "0.04.06";
 
   src = fetchFromGitHub {
     owner = "ColinIanKing";
     repo = "powerstat";
     rev = "V${finalAttrs.version}";
-    hash = "sha256-KR+Nzm9uRISNuqqnlTwfQP1jvSK4lAy//zdn7M8HPLk=";
+    hash = "sha256-naCaCwteDYwIGqvffRGc5AoYMOXHP2OlKMx4zaEztmE=";
   };
 
   installFlags = [
