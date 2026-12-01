From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tango-database: 5.29 -> 5.31
Date: Tue, 01 Dec 2026 22:38:42 +0000
Message-ID: <596316.patch.f0e15bfc39b8@nixpkgs.nixlore.dev>
In-Reply-To: <596316@nixpkgs.nixlore.dev>
References: <596316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596316/commits/f0e15bfc39b867dbc09f05e3a64e6a7d1b355b5a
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
