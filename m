From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grav_2: 2.2.29 -> 2.2.35
Date: Fri, 27 Nov 2026 18:09:57 +0000
Message-ID: <594286.patch.e09dd43e78bc@nixpkgs.nixlore.dev>
In-Reply-To: <594286@nixpkgs.nixlore.dev>
References: <594286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594286/commits/e09dd43e78bced80bb9aba4d785a85416186eb8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grav_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grav_2/package.nix b/pkgs/by-name/gr/grav_2/package.nix
index 7c77a76c3197..96e5dfb09008 100644
--- a/pkgs/by-name/gr/grav_2/package.nix
+++ b/pkgs/by-name/gr/grav_2/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "grav";
-  version = "2.2.29";
+  version = "2.2.35";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,7 +18,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     in
     fetchzip {
       url = "https://github.com/getgrav/grav/releases/download/${v}/grav-admin-v${v}.zip";
-      hash = "sha256-Q4dGfBID9wi3K6NAB/JFxQHrs4wqtPq9hBVd5zEJ07Q=";
+      hash = "sha256-3CrjIGuKv5yHIC/VN+xHTfzo3xVqmrslgefmuQWR63Y=";
     };
 
   patches = [
