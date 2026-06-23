From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tango-database: 5.29 -> 5.31
Date: Tue, 23 Jun 2026 01:18:35 +0000
Message-ID: <534433.patch.2747ed1ef213@nixpkgs.nixlore.dev>
In-Reply-To: <534433@nixpkgs.nixlore.dev>
References: <534433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534433/commits/2747ed1ef213c4a552e14746b84c89edb3e670ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tango-database/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tango-database/package.nix b/pkgs/by-name/ta/tango-database/package.nix
index aee11cc52709..670eae78b176 100644
--- a/pkgs/by-name/ta/tango-database/package.nix
+++ b/pkgs/by-name/ta/tango-database/package.nix
@@ -17,14 +17,14 @@
 # See $out/share/tango/db/create_db.sh
 stdenv.mkDerivation (finalAttrs: {
   pname = "tango-database";
-  version = "5.29";
+  version = "5.31";
 
   src = fetchFromGitLab {
     owner = "tango-controls";
     repo = "TangoDatabase";
     tag = "Database-Release-${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-oKihVbsFXcduCWZo8EU89IWMyMsdJaxVCMXBbGvNT+U=";
+    hash = "sha256-nuIYP12i5etbkxR/Uf28rM1/RlnFVtWUyovCTfDk03Q=";
   };
 
   nativeBuildInputs = [
