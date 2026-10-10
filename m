From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jan: lowercase pname
Date: Sat, 10 Oct 2026 08:57:23 +0000
Message-ID: <572424.patch.62106da1614f@nixpkgs.nixlore.dev>
In-Reply-To: <572424@nixpkgs.nixlore.dev>
References: <572424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572424/commits/62106da1614fb5f4bf69e0bd7bc4594a28290666
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ja/jan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
index dc09678dba00..ff11275295cb 100644
--- a/pkgs/by-name/ja/jan/package.nix
+++ b/pkgs/by-name/ja/jan/package.nix
@@ -24,7 +24,7 @@ let
   };
 
   appimageContents = appimageTools.extract {
-    pname = "Jan";
+    pname = "jan";
     inherit version;
     src = linux-src;
   };
@@ -45,7 +45,7 @@ let
   };
 
   linux = appimageTools.wrapType2 {
-    pname = "Jan";
+    pname = "jan";
     inherit version;
     src = linux-src;
 
@@ -62,7 +62,7 @@ let
   };
 
   darwin = stdenvNoCC.mkDerivation {
-    pname = "Jan";
+    pname = "jan";
     inherit version;
 
     strictDeps = true;
