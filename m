From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smtp4dev: 3.10.2 -> 3.10.3
Date: Tue, 30 Sep 2025 10:57:06 +0000
Message-ID: <447448.patch.1287b306971e@nixpkgs.nixlore.dev>
In-Reply-To: <447448@nixpkgs.nixlore.dev>
References: <447448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447448/commits/1287b306971e96d23f8d7886307f786ba476ffdc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rnwood/smtp4dev/compare/3.10.2...3.10.3
(cherry picked from commit 0460e43b1e2ec542cb8213eec488eecb96458746)
---
 pkgs/by-name/sm/smtp4dev/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
index d2e6ebe89ba0..56b5bdcede9c 100644
--- a/pkgs/by-name/sm/smtp4dev/package.nix
+++ b/pkgs/by-name/sm/smtp4dev/package.nix
@@ -11,13 +11,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "smtp4dev";
-  version = "3.10.2";
+  version = "3.10.3";
 
   src = fetchFromGitHub {
     owner = "rnwood";
     repo = "smtp4dev";
     tag = finalAttrs.version;
-    hash = "sha256-0j5r5YO1wHg3N/OX81UE2YCqhqIaQuSGZa2uh2y+zqs=";
+    hash = "sha256-bbo4kke0deZQoD08dbUKsLUhjg/z7TaIr5qmU4SETNg=";
   };
 
   patches = [ ./smtp4dev-npm-packages.patch ];
