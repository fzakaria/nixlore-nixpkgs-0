From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgadmin4: 9.11 -> 9.12
Date: Sat, 07 Feb 2026 16:07:46 +0000
Message-ID: <487994.patch.cfb98293c82a@nixpkgs.nixlore.dev>
In-Reply-To: <487994@nixpkgs.nixlore.dev>
References: <487994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487994/commits/cfb98293c82a87737ccd68e66d01ebf3f74601df
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/pg/pgadmin4/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pgadmin4/package.nix b/pkgs/by-name/pg/pgadmin4/package.nix
index 91b26eb89a3e..326dd50b7a2f 100644
--- a/pkgs/by-name/pg/pgadmin4/package.nix
+++ b/pkgs/by-name/pg/pgadmin4/package.nix
@@ -20,14 +20,14 @@
 
 let
   pname = "pgadmin";
-  version = "9.11";
-  yarnHash = "sha256-x8EbZPQxCRBfeBXJGHW1tyN3tWzTqlMGvftizspfBRw=";
+  version = "9.12";
+  yarnHash = "sha256-PEqs2gSreCNE06EjiD3M+xQtDb8SqYW15WkarS63Lvs=";
 
   src = fetchFromGitHub {
     owner = "pgadmin-org";
     repo = "pgadmin4";
     rev = "REL-${lib.versions.major version}_${lib.versions.minor version}";
-    hash = "sha256-t+TdudbCq68fXJrcAzyESZTiA4qVkQgwF4efc4IJrl0=";
+    hash = "sha256-DHV6YhkufEoEId4naFzm06BwRTfrQG14HFIn0P13D08=";
   };
 
   # keep the scope, as it is used throughout the derivation and tests
