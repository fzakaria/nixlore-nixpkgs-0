From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghatm: 0.3.7 -> 1.0.0
Date: Wed, 31 Dec 2025 20:12:45 +0000
Message-ID: <475709.patch.b76f1ab4ee93@nixpkgs.nixlore.dev>
In-Reply-To: <475709@nixpkgs.nixlore.dev>
References: <475709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475709/commits/b76f1ab4ee938629cb3f9b4ae2f2deca92b1bc0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghatm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghatm/package.nix b/pkgs/by-name/gh/ghatm/package.nix
index ef5c780c0fab..2adbb39e7ce5 100644
--- a/pkgs/by-name/gh/ghatm/package.nix
+++ b/pkgs/by-name/gh/ghatm/package.nix
@@ -9,16 +9,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "ghatm";
-  version = "0.3.7";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "suzuki-shunsuke";
     repo = "ghatm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t8DjUHsbU1ovBaB2bINEG7gpm1MFQCnoanunfrrTKWU=";
+    hash = "sha256-MX1VilyfxJ9GKIkDSGeAE007DyjPkWL5W4b08EqAyC4=";
   };
 
-  vendorHash = "sha256-M0FOwsyXgNr05uofTZN6XcoWU/xaGVPE4ncyzddTKEI=";
+  vendorHash = "sha256-CQ2HAyBuULKbmGdJ9RmPYFr2nZYxDePoJu+k8cjKxpk=";
 
   ldflags = [
     "-s"
