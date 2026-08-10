From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxvdmtool: use pname instead of name
Date: Mon, 10 Aug 2026 09:17:35 +0000
Message-ID: <551063.patch.91b05d008375@nixpkgs.nixlore.dev>
In-Reply-To: <551063@nixpkgs.nixlore.dev>
References: <551063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551063/commits/91b05d008375201a4fab5edd1f2050181952d9de
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuxvdmtool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tuxvdmtool/package.nix b/pkgs/by-name/tu/tuxvdmtool/package.nix
index ed5f8d321c50..0459f46afcc8 100644
--- a/pkgs/by-name/tu/tuxvdmtool/package.nix
+++ b/pkgs/by-name/tu/tuxvdmtool/package.nix
@@ -5,7 +5,7 @@
 }:
 
 rustPlatform.buildRustPackage {
-  name = "tuxvdmtool";
+  pname = "tuxvdmtool";
   version = "0.2.0-unstable-2026-03-15";
 
   src = fetchFromGitHub {
