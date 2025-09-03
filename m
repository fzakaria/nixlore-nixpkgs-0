From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bashdb: add meta details
Date: Wed, 03 Sep 2025 12:50:40 +0000
Message-ID: <439846.patch.03012975a9a4@nixpkgs.nixlore.dev>
In-Reply-To: <439846@nixpkgs.nixlore.dev>
References: <439846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439846/commits/03012975a9a4350a7c387e8cec1bb4fadcdbddc2
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bashdb/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bashdb/package.nix b/pkgs/by-name/ba/bashdb/package.nix
index 7fd329f914d9..0a892efc0beb 100644
--- a/pkgs/by-name/ba/bashdb/package.nix
+++ b/pkgs/by-name/ba/bashdb/package.nix
@@ -44,10 +44,14 @@ stdenv.mkDerivation {
   ];
 
   meta = {
-    description = "Bash script debugger";
-    mainProgram = "bashdb";
     homepage = "https://bashdb.sourceforge.net/";
+    description = "A gdb-like debugger for bash";
+    longDescription = ''
+      The Bash Debugger Project is a source-code debugger for bash that follows
+      the gdb command syntax.
+    '';
     license = lib.licenses.gpl2Plus;
+    mainProgram = "bashdb";
     platforms = lib.platforms.linux;
   };
 }
