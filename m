From: "Luna Simons" <luna@bddvlpr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gimp: add bddvlpr as maintainer
Date: Tue, 31 Mar 2026 09:34:01 +0000
Message-ID: <505244.patch.4c33e80d7d40@nixpkgs.nixlore.dev>
In-Reply-To: <505244@nixpkgs.nixlore.dev>
References: <505244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505244/commits/4c33e80d7d408e499e0ec474fcf9bc9dda38fae5
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gimp/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index cfc5a55216ff..b6b50a672214 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -339,7 +339,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "GNU Image Manipulation Program";
     homepage = "https://www.gimp.org/";
     donationPage = "https://www.gimp.org/donating/";
-    maintainers = with lib.maintainers; [ jtojnar ];
+    maintainers = with lib.maintainers; [
+      jtojnar
+      bddvlpr
+    ];
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     # Build invokes built binary to convert assets, binary hangs during plugin loading on big-endian platforms (s390x, ppc64)
