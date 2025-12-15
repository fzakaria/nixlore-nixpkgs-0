From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/47] leanify: unstable-2025-05-15 -> 0.4.3-unstable-2025-12-12
Date: Mon, 15 Dec 2025 09:52:07 +0000
Message-ID: <470977.patch.5a28d9293ffc@nixpkgs.nixlore.dev>
In-Reply-To: <470977@nixpkgs.nixlore.dev>
References: <470977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470977/commits/5a28d9293ffc79ef6b0bfa36128506ce6d14c606
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leanify/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/leanify/package.nix b/pkgs/by-name/le/leanify/package.nix
index f136400c0496..9e7bed6792ec 100644
--- a/pkgs/by-name/le/leanify/package.nix
+++ b/pkgs/by-name/le/leanify/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "leanify";
-  version = "unstable-2025-05-15";
+  version = "0.4.3-unstable-2025-12-12";
 
   src = fetchFromGitHub {
     owner = "JayXon";
     repo = "Leanify";
-    rev = "42770e600b32962e7110c24b5fcaa8c7c2144b17";
-    hash = "sha256-njfMR2DSKeVh+ZUewall7837E9JY3nhrTxO4LOY1pEo=";
+    rev = "d2ba1671056e022623e8445f5700670bc05204bf";
+    hash = "sha256-MXQnJyA6z01lodes6CINV7mzbRr6GnZaMAsjloGJzeg=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
