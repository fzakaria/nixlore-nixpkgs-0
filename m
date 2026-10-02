From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua5_5: 5.5.0 -> 5.5.1
Date: Fri, 02 Oct 2026 12:20:11 +0000
Message-ID: <569423.patch.161d92f41de6@nixpkgs.nixlore.dev>
In-Reply-To: <569423@nixpkgs.nixlore.dev>
References: <569423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569423/commits/161d92f41de6271909b56f0e787ffee3addd71d6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cf4c2cf92a49ab0cc4d15bee1ce93dc9a6511106)
---
 pkgs/development/interpreters/lua-5/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
index 50843b9a6583..73e3e9cb8462 100644
--- a/pkgs/development/interpreters/lua-5/default.nix
+++ b/pkgs/development/interpreters/lua-5/default.nix
@@ -111,8 +111,8 @@ in
 rec {
   lua5_5 = callPackage ./interpreter.nix {
     self = lua5_5;
-    version = "5.5.0";
-    hash = "sha256-V8zDK7vQBcq3W8xSREBSU1r2kXiduiuQFtXFBkDWiz0=";
+    version = "5.5.1";
+    hash = "sha256-HEtAaNZwYfKiIxrStUIud6zqFIfqmJD2Mgr2FPQ3Pc4=";
     makeWrapper = makeBinaryWrapper;
     inherit passthruFun;
 
