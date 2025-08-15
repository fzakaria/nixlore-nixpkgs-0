From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iaito: 5.9.9 -> 6.0.0
Date: Fri, 15 Aug 2025 19:30:33 +0000
Message-ID: <434048.patch.5ef0d02b1d78@nixpkgs.nixlore.dev>
In-Reply-To: <434048@nixpkgs.nixlore.dev>
References: <434048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434048/commits/5ef0d02b1d785f6da1b49cc4ae8d698f2067e0de
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/iaito/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/iaito/default.nix b/pkgs/tools/security/iaito/default.nix
index 6bb5cd1ddebb..c4fbb6987fc4 100644
--- a/pkgs/tools/security/iaito/default.nix
+++ b/pkgs/tools/security/iaito/default.nix
@@ -14,13 +14,13 @@
 
 let
   pname = "iaito";
-  version = "5.9.9";
+  version = "6.0.0";
 
   main_src = fetchFromGitHub rec {
     owner = "radareorg";
     repo = pname;
     tag = version;
-    hash = "sha256-y8Mfd7BmnMFJ9mpGKVL3i4VRxrzJ1gXaSsUQIFB9Wd4=";
+    hash = "sha256-bwGKHc2jlf1C/25CEoDUCLr6zOhAJES7+PvcGVyO8To=";
     name = repo;
   };
 
