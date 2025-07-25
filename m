From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rimsort: run nixfmt
Date: Fri, 25 Jul 2025 01:02:08 +0000
Message-ID: <428195.patch.117b647f095a@nixpkgs.nixlore.dev>
In-Reply-To: <428195@nixpkgs.nixlore.dev>
References: <428195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428195/commits/117b647f095ab9ab9923f5c99364a2070d9bf9e0
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rimsort/package.nix | 63 ++++++++++++++---------------
 1 file changed, 31 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
index d5f569cf45ef..43e844b9560b 100644
--- a/pkgs/by-name/ri/rimsort/package.nix
+++ b/pkgs/by-name/ri/rimsort/package.nix
@@ -72,38 +72,37 @@ stdenv.mkDerivation {
     makeBinaryWrapper
   ];
 
-  buildInputs =
-    [
-      todds
-      steamfiles
-    ]
-    ++ builtins.attrValues {
-      inherit (python3Packages)
-        beautifulsoup4
-        certifi
-        chardet
-        imageio
-        loguru
-        lxml
-        msgspec
-        natsort
-        networkx
-        packaging
-        platformdirs
-        psutil
-        pygit2
-        pygithub
-        pyperclip
-        pyside6
-        requests
-        sqlalchemy
-        steam
-        toposort
-        watchdog
-        xmltodict
-        steamworkspy
-        ;
-    };
+  buildInputs = [
+    todds
+    steamfiles
+  ]
+  ++ builtins.attrValues {
+    inherit (python3Packages)
+      beautifulsoup4
+      certifi
+      chardet
+      imageio
+      loguru
+      lxml
+      msgspec
+      natsort
+      networkx
+      packaging
+      platformdirs
+      psutil
+      pygit2
+      pygithub
+      pyperclip
+      pyside6
+      requests
+      sqlalchemy
+      steam
+      toposort
+      watchdog
+      xmltodict
+      steamworkspy
+      ;
+  };
 
   dontBuild = true;
 
