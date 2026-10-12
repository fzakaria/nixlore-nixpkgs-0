From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tether: 0.2.35 -> 0.2.37
Date: Mon, 12 Oct 2026 10:32:34 +0000
Message-ID: <573144.patch.98e01791ca71@nixpkgs.nixlore.dev>
In-Reply-To: <573144@nixpkgs.nixlore.dev>
References: <573144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573144/commits/98e01791ca71912d52073b3bf7b62712ba9b2118
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tether/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tether/package.nix b/pkgs/by-name/te/tether/package.nix
index ba9cfb415d13..2097f0931e3c 100644
--- a/pkgs/by-name/te/tether/package.nix
+++ b/pkgs/by-name/te/tether/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tether";
-  version = "0.2.35";
+  version = "0.2.37";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "zackb";
     repo = "tether";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-s9bjjSGTuQ7xevAaSZ3y3/V/UQmhsFnqhEneLFCKSy4=";
+    hash = "sha256-kJ2yOyL9NPrYW8gxEBDgoPMhyt2z3sNj6Hj32QLKZW8=";
   };
 
   postPatch = ''
