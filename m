From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.basic_cmds: set license to bsd3
Date: Fri, 21 Aug 2026 15:41:31 +0000
Message-ID: <555109.patch.344273fedfde@nixpkgs.nixlore.dev>
In-Reply-To: <555109@nixpkgs.nixlore.dev>
References: <555109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555109/commits/344273fedfde85b36a500674dc486847aeb8daef
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found no refrence to `ISC` in the source code
---
 pkgs/os-specific/darwin/by-name/ba/basic_cmds/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/ba/basic_cmds/package.nix b/pkgs/os-specific/darwin/by-name/ba/basic_cmds/package.nix
index df11030e7f89..63488886281d 100644
--- a/pkgs/os-specific/darwin/by-name/ba/basic_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/ba/basic_cmds/package.nix
@@ -12,9 +12,6 @@ mkAppleDerivation {
 
   meta = {
     description = "Basic commands for Darwin";
-    license = [
-      lib.licenses.isc
-      lib.licenses.bsd3
-    ];
+    license = lib.licenses.bsd3;
   };
 }
