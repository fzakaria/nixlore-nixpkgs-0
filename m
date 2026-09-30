From: "Fijxu" <fijxu@nadeko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shards: add maintainer Fijxu
Date: Wed, 30 Sep 2026 22:22:33 +0000
Message-ID: <568801.patch.485be3b78f29@nixpkgs.nixlore.dev>
In-Reply-To: <568801@nixpkgs.nixlore.dev>
References: <568801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568801/commits/485be3b78f29a076442078281431c7da9c9f9a6c
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shards/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shards/package.nix b/pkgs/by-name/sh/shards/package.nix
index 53b7a1b54c7f..73d5352cf72d 100644
--- a/pkgs/by-name/sh/shards/package.nix
+++ b/pkgs/by-name/sh/shards/package.nix
@@ -27,7 +27,10 @@ crystal.buildCrystalPackage rec {
     description = "Dependency manager for the Crystal language";
     mainProgram = "shards";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ peterhoeg ];
+    maintainers = with lib.maintainers; [
+      peterhoeg
+      Fijxu
+    ];
     inherit (crystal.meta) homepage platforms;
   };
 }
