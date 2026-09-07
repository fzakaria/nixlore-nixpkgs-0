From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fbalpha2012: 0-unstable-2026-04-20 -> 0-unstable-2026-07-28
Date: Mon, 07 Sep 2026 22:36:38 +0000
Message-ID: <561063.patch.6910807137b7@nixpkgs.nixlore.dev>
In-Reply-To: <561063@nixpkgs.nixlore.dev>
References: <561063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561063/commits/6910807137b7411138a7540426ee6469bc81503f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/fbalpha2012.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/fbalpha2012.nix b/pkgs/by-name/li/libretroPackages/cores/fbalpha2012.nix
index 4720c7a6e062..6cfe1c49b323 100644
--- a/pkgs/by-name/li/libretroPackages/cores/fbalpha2012.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/fbalpha2012.nix
@@ -7,13 +7,13 @@
 }:
 mkLibretroCore rec {
   core = "fbalpha2012";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-07-28";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "fbalpha2012";
-    rev = "95fa35582b1ca7ce68de3313615794c8c9d8d7c0";
-    hash = "sha256-9F970HETDJsttoQOlqg2dFMzff/drR7G8MxXaSlWTHI=";
+    rev = "0ce31536bef3162fe7e69ff5f555334ec4913cef";
+    hash = "sha256-b5pCf5gn/mHoh8+/mIQPxVq1kl5UlDURp4SB5nNsGBI=";
   };
 
   sourceRoot = "${src.name}/svn-current/trunk";
