From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2026-04-29 -> 0-unstable-2026-05-07
Date: Thu, 07 May 2026 23:47:43 +0000
Message-ID: <517854.patch.2c3d06de83f7@nixpkgs.nixlore.dev>
In-Reply-To: <517854@nixpkgs.nixlore.dev>
References: <517854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517854/commits/2c3d06de83f762729327cd9708f1261a5d56e367
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 7e4fdf0e66e1..027f6224f1af 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -8,12 +8,12 @@
 }:
 let
   pname = "models-dev";
-  version = "0-unstable-2026-04-29";
+  version = "0-unstable-2026-05-07";
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "e8b5a27723f124e195d60ff18dfe42735dd76aff";
-    hash = "sha256-lGryqSZf/baGL8HP1aKK8zQ5hr5UuyIaATmjcgGkCMI=";
+    rev = "2e5b87a9c20c198dba4e3c8eba3ccfa959499790";
+    hash = "sha256-dZLzWgur3zccc92/iaeckcCMCFYOqBz49p1b5gzMaDY=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
