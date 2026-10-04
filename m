From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hackrf: change license to gpl2Plus, add VZstless as maintainer
Date: Sun, 04 Oct 2026 15:21:39 +0000
Message-ID: <570191.patch.8b96073c605b@nixpkgs.nixlore.dev>
In-Reply-To: <570191@nixpkgs.nixlore.dev>
References: <570191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570191/commits/8b96073c605b107d7a41f81877f155b013aa6191
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hackrf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/hackrf/package.nix b/pkgs/by-name/ha/hackrf/package.nix
index 12949a9f526c..c1507a0ea6d6 100644
--- a/pkgs/by-name/ha/hackrf/package.nix
+++ b/pkgs/by-name/ha/hackrf/package.nix
@@ -43,8 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Open source SDR platform";
     homepage = "https://greatscottgadgets.com/hackrf/";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ VZstless ];
   };
 })
