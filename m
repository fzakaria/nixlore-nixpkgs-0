From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grav_2: 2.2.35 -> 2.2.40
Date: Mon, 07 Dec 2026 18:21:32 +0000
Message-ID: <598867.patch.8c17416e9380@nixpkgs.nixlore.dev>
In-Reply-To: <598867@nixpkgs.nixlore.dev>
References: <598867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598867/commits/8c17416e93809f42d91296aff2b98ed2f611e750
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grav_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grav_2/package.nix b/pkgs/by-name/gr/grav_2/package.nix
index 96e5dfb09008..be53174529dd 100644
--- a/pkgs/by-name/gr/grav_2/package.nix
+++ b/pkgs/by-name/gr/grav_2/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "grav";
-  version = "2.2.35";
+  version = "2.2.40";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,7 +18,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     in
     fetchzip {
       url = "https://github.com/getgrav/grav/releases/download/${v}/grav-admin-v${v}.zip";
-      hash = "sha256-3CrjIGuKv5yHIC/VN+xHTfzo3xVqmrslgefmuQWR63Y=";
+      hash = "sha256-te5dugwyyVfxZDV8whk091b2+x460ugEGJyi+0TfhCk=";
     };
 
   patches = [
