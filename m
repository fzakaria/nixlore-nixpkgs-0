From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tblite: fix licenses
Date: Tue, 06 Oct 2026 03:38:02 +0000
Message-ID: <570733.patch.1baeee688ef1@nixpkgs.nixlore.dev>
In-Reply-To: <570733@nixpkgs.nixlore.dev>
References: <570733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570733/commits/1baeee688ef1aefe97d0b6ab8d9b2c89139f7065
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/chemistry/tblite/default.nix           | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/science/chemistry/tblite/default.nix b/pkgs/development/libraries/science/chemistry/tblite/default.nix
index a10cea0d64db..19ea81f279b7 100644
--- a/pkgs/development/libraries/science/chemistry/tblite/default.nix
+++ b/pkgs/development/libraries/science/chemistry/tblite/default.nix
@@ -103,10 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Light-weight tight-binding framework";
     mainProgram = "tblite";
-    license = with lib.licenses; [
-      gpl3Plus
-      lgpl3Plus
-    ];
+    license = lib.licenses.lgpl3Plus;
     homepage = "https://github.com/tblite/tblite";
     changelog = "https://github.com/tblite/tblite/releases/tag/${finalAttrs.src.tag}";
     platforms = lib.platforms.linux;
