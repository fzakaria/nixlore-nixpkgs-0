From: "dbeley" <6568955+dbeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] feishin: 1.4.2 -> 1.5.0
Date: Mon, 09 Mar 2026 15:19:39 +0000
Message-ID: <498264.patch.ae82460dbb46@nixpkgs.nixlore.dev>
In-Reply-To: <498264@nixpkgs.nixlore.dev>
References: <498264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498264/commits/ae82460dbb46121683f3a6766ea6cead7fa5c811
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aed3508c987382d9c77b861971ab5ccdc1a23909)
---
 pkgs/by-name/fe/feishin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
index a0d95ec813e3..185628211170 100644
--- a/pkgs/by-name/fe/feishin/package.nix
+++ b/pkgs/by-name/fe/feishin/package.nix
@@ -16,13 +16,13 @@
 }:
 let
   pname = "feishin";
-  version = "1.4.2";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "jeffvli";
     repo = "feishin";
     tag = "v${version}";
-    hash = "sha256-eXa4LD3lH82wKP9mMe2HK9pGm6lGfVxrOpaut+lOgNM=";
+    hash = "sha256-fDGKHe7f2bdxCc88rG9+WDFFCROVtbq5gsoHNLIjuzg=";
   };
 
   electron = electron_39;
