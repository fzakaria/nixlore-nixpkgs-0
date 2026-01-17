From: "adam-tj" <adamplusplus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] steam-art-manager: Attempting to properly format maintainer-list.nix
Date: Sat, 17 Jan 2026 03:47:17 +0000
Message-ID: <480905.patch.d52bea35b2c7@nixpkgs.nixlore.dev>
In-Reply-To: <480905@nixpkgs.nixlore.dev>
References: <480905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480905/commits/d52bea35b2c761c24498e5c20c314d6cb82ae25e
X-GitHub-Login: adam-tj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 01b11f595693..46f0d0d28dcb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -588,6 +588,11 @@
       { fingerprint = "CE85 54F7 B9BC AC0D D648  5661 AB5F C04C 3C94 443F"; }
     ];
   };
+  adam-tj = {
+    github = "adam-tj";
+    githubId = 9314405;
+    name = "Adam Tjörnhammar";
+  };
   adam248 = {
     email = "adamjbutler091@gmail.com";
     github = "adam248";
@@ -612,11 +617,6 @@
     githubId = 749381;
     name = "Adam Tulinius";
   };
-  adam-tj = {
-    github = "adam-tj";
-    githubId = "9314405";
-    name = "Adam Tjörnhammar";
-  };
   adda = {
     email = "chocholaty.david@protonmail.com";
     matrix = "@adda0:matrix.org";
