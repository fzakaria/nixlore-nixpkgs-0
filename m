From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pa-dlna: 1.2 -> 1.2.1
Date: Thu, 25 Jun 2026 01:29:40 +0000
Message-ID: <535118.patch.b1e951466a01@nixpkgs.nixlore.dev>
In-Reply-To: <535118@nixpkgs.nixlore.dev>
References: <535118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535118/commits/b1e951466a01afd116038ed49dd38b5d37b5563c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pa-dlna/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pa-dlna/package.nix b/pkgs/by-name/pa/pa-dlna/package.nix
index 871f73d77572..25901a9ca3a6 100644
--- a/pkgs/by-name/pa/pa-dlna/package.nix
+++ b/pkgs/by-name/pa/pa-dlna/package.nix
@@ -11,7 +11,7 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "pa-dlna";
-  version = "1.2";
+  version = "1.2.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -20,7 +20,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     owner = "xdegaye";
     repo = "pa-dlna";
     tag = finalAttrs.version;
-    hash = "sha256-f0JGJwenKH/4LQv40AhmpYmzAzqkSUhdTBeB4VzqTaQ=";
+    hash = "sha256-RUrT5/TY6bflSXtkbVn7D0hS+J6R2Pcg3Vv/tIdT96s=";
   };
 
   postPatch = ''
