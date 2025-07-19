From: "silmaril" <github@silmaril.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] correct order of entries
Date: Sat, 19 Jul 2025 17:14:20 +0000
Message-ID: <426712.patch.0a5a8c16aec8@nixpkgs.nixlore.dev>
In-Reply-To: <426712@nixpkgs.nixlore.dev>
References: <426712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426712/commits/0a5a8c16aec8b86526d4f67c1627bfdc88f808ed
X-GitHub-Login: silmaril42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 488562b57bae..a6e86cb67789 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23311,6 +23311,12 @@
     github = "silky";
     githubId = 129525;
   };
+  silmaril = {
+    name = "silmaril";
+    email = "nix@silmaril.de";
+    github = "silmaril42";
+    githubId = 31900904;
+  };
   sils = {
     name = "Silas Schöffel";
     email = "sils@sils.li";
@@ -23324,12 +23330,6 @@
     githubId = 11022302;
     name = "silvanshade";
   };
-  silmaril = {
-    name = "silmaril";
-    email = "nix@silmaril.de";
-    github = "silmaril42";
-    githubId = 31900904;
-  };
   Silver-Golden = {
     name = "Brendan Golden";
     email = "github+nixpkgs@brendan.ie";
