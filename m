From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grav: 1.7.53.2 -> 1.7.53.3
Date: Tue, 08 Sep 2026 18:15:20 +0000
Message-ID: <561352.patch.a59160023cc6@nixpkgs.nixlore.dev>
In-Reply-To: <561352@nixpkgs.nixlore.dev>
References: <561352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561352/commits/a59160023cc62ae557906d31e2fe98f7895e9b73
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grav/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grav/package.nix b/pkgs/by-name/gr/grav/package.nix
index 0e437d3fc35d..503e7363595e 100644
--- a/pkgs/by-name/gr/grav/package.nix
+++ b/pkgs/by-name/gr/grav/package.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "1.7.53.2";
+  version = "1.7.53.3";
 in
 stdenvNoCC.mkDerivation {
   pname = "grav";
@@ -17,7 +17,7 @@ stdenvNoCC.mkDerivation {
   # nixpkgs-update: no auto update
   src = fetchzip {
     url = "https://github.com/getgrav/grav/releases/download/${version}/grav-admin-v${version}.zip";
-    hash = "sha256-6cQotHwIwWFR5phFQI9r79jpd+iYA1HpFBbYIzEVBsc=";
+    hash = "sha256-O8XhzwCeaJI8Bu5ra5VqR7UGUyLzUl37FLAdLlNlzhI=";
   };
 
   patches = [
