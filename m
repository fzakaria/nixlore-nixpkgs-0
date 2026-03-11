From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resolve-march-native: 6.0.1 -> 6.1.0
Date: Wed, 11 Mar 2026 15:58:03 +0000
Message-ID: <498920.patch.422da6c741ed@nixpkgs.nixlore.dev>
In-Reply-To: <498920@nixpkgs.nixlore.dev>
References: <498920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498920/commits/422da6c741ed4db1bbdf83b11e33a182f7427182
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resolve-march-native/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/resolve-march-native/package.nix b/pkgs/by-name/re/resolve-march-native/package.nix
index e2aa40503981..ee65500b5454 100644
--- a/pkgs/by-name/re/resolve-march-native/package.nix
+++ b/pkgs/by-name/re/resolve-march-native/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "resolve-march-native";
-  version = "6.0.1";
+  version = "6.1.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "hartwork";
     repo = "resolve-march-native";
     tag = finalAttrs.version;
-    hash = "sha256-YJvKLHxn80RRVEOGeg9BwxhDZ8Hhg5Qa6ryLOXumY5w=";
+    hash = "sha256-TnsG3lFXF3XArrbPBS7EN2bdUvEgiNH+sHhb0gHLEYk=";
   };
 
   # NB: The tool uses gcc at runtime to resolve the -march=native flags
