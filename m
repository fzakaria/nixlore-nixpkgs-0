From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiiuse: 0.15.7 -> 0.16.0
Date: Sun, 11 Oct 2026 06:20:00 +0000
Message-ID: <572714.patch.4317ef54aa77@nixpkgs.nixlore.dev>
In-Reply-To: <572714@nixpkgs.nixlore.dev>
References: <572714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572714/commits/4317ef54aa77310f741946497d3c48be9659280d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiiuse/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wiiuse/package.nix b/pkgs/by-name/wi/wiiuse/package.nix
index 8b6cb9ad0847..3ca751156742 100644
--- a/pkgs/by-name/wi/wiiuse/package.nix
+++ b/pkgs/by-name/wi/wiiuse/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wiiuse";
-  version = "0.15.7";
+  version = "0.16.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "wiiuse";
     repo = "wiiuse";
     tag = finalAttrs.version;
-    hash = "sha256-kB/iGzpO9lin3bTDlXBwZEdEg5UOivU1mnWDj/E44k4=";
+    hash = "sha256-1NLwS/GVEKyKz/WrKKRYaOir64YhZTTAYk/ot9EOGHI=";
   };
 
   outputs = [
