From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pugixml: 1.15 -> 1.16
Date: Tue, 16 Jun 2026 22:25:53 +0000
Message-ID: <532481.patch.9dbf5bd0f6db@nixpkgs.nixlore.dev>
In-Reply-To: <532481@nixpkgs.nixlore.dev>
References: <532481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532481/commits/9dbf5bd0f6dbde429c478256cee1d08c30f1c75e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pugixml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/pugixml/package.nix b/pkgs/by-name/pu/pugixml/package.nix
index 1fe799dbb7fa..c4e1727cd56c 100644
--- a/pkgs/by-name/pu/pugixml/package.nix
+++ b/pkgs/by-name/pu/pugixml/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pugixml";
-  version = "1.15";
+  version = "1.16";
 
   src = fetchFromGitHub {
     owner = "zeux";
     repo = "pugixml";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t/57lg32KgKPc7qRGQtO/GOwHRqoj78lllSaE/A8Z9Q=";
+    hash = "sha256-gdfVktqG4Adcq1QvLyvx7EFV336gnNWXL+X/NOFJ0gs=";
   };
 
   outputs = [ "out" ] ++ lib.optionals shared [ "dev" ];
