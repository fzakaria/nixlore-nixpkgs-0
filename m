From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgschema: 1.14.1 -> 2.0.0
Date: Fri, 04 Dec 2026 14:15:11 +0000
Message-ID: <597510.patch.e403403bff2b@nixpkgs.nixlore.dev>
In-Reply-To: <597510@nixpkgs.nixlore.dev>
References: <597510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597510/commits/e403403bff2be15401471ccc27b1038e3301a73b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgschema/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgschema/package.nix b/pkgs/by-name/pg/pgschema/package.nix
index 3cb3fa1842eb..666945aadb0b 100644
--- a/pkgs/by-name/pg/pgschema/package.nix
+++ b/pkgs/by-name/pg/pgschema/package.nix
@@ -10,14 +10,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "pgschema";
-  version = "1.14.1";
+  version = "2.0.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pgplex";
     repo = "pgschema";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-shpZ13DHHqJkpLcj1+ME5FluLKEN1TnPNRxP4Mpe1lI=";
+    hash = "sha256-9NSGNBak14UpGlQqYl8hdQaQthxF9GrcIOOeNZ0xkfs=";
   };
 
   # Adapted from $src/nix/pgschema.nix
