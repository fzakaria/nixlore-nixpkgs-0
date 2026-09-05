From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] json_c: 0.18 -> 0.19
Date: Sat, 05 Sep 2026 03:21:52 +0000
Message-ID: <560095.patch.3fce3bda9b45@nixpkgs.nixlore.dev>
In-Reply-To: <560095@nixpkgs.nixlore.dev>
References: <560095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560095/commits/3fce3bda9b45667a9fd2361ed7af3c4329be4e14
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/json-c/json-c/blob/json-c-0.19-20260627/ChangeLog
diff: https://github.com/json-c/json-c/compare/json-c-0.18-20240915...json-c-0.19-20260627
---
 pkgs/by-name/js/json_c/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/js/json_c/package.nix b/pkgs/by-name/js/json_c/package.nix
index b84b4e89f7d3..725ee97e1937 100644
--- a/pkgs/by-name/js/json_c/package.nix
+++ b/pkgs/by-name/js/json_c/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "json-c";
-  version = "0.18";
+  version = "0.19";
 
   src = fetchFromGitHub {
     owner = "json-c";
     repo = "json-c";
-    tag = "json-c-0.18-20240915";
-    hash = "sha256-UyMXr8Vc6kDOx1/lD2YKPiHdaTotXAF9ak0yQuwrSUA=";
+    tag = "json-c-0.19-20260627";
+    hash = "sha256-ZfwVOU6PJKHSj7XVZh5BUb3VJ+lHXZVMPdHh5fgrock=";
   };
 
   outputs = [
