From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qlcplus: add giomf as maintainer
Date: Sun, 16 Aug 2026 19:25:33 +0000
Message-ID: <553412.patch.4534644008d3@nixpkgs.nixlore.dev>
In-Reply-To: <553412@nixpkgs.nixlore.dev>
References: <553412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553412/commits/4534644008d31269db7c0dc937547ab27669fa82
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ql/qlcplus/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ql/qlcplus/package.nix b/pkgs/by-name/ql/qlcplus/package.nix
index 565e06f3f723..64dd6a6cf2c2 100644
--- a/pkgs/by-name/ql/qlcplus/package.nix
+++ b/pkgs/by-name/ql/qlcplus/package.nix
@@ -83,7 +83,9 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Free and cross-platform software to control DMX or analog lighting systems like moving heads, dimmers, scanners etc";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      giomf
+    ];
     license = lib.licenses.asl20;
     platforms = lib.platforms.all;
     homepage = "https://www.qlcplus.org/";
