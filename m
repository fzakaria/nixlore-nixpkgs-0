From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grav: 1.7.53.3 -> 1.7.53.5
Date: Thu, 08 Oct 2026 18:16:26 +0000
Message-ID: <571816.patch.d8bc7c417f0c@nixpkgs.nixlore.dev>
In-Reply-To: <571816@nixpkgs.nixlore.dev>
References: <571816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571816/commits/d8bc7c417f0ce01cf653eb3e1dd0b49a279ccacf
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grav/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grav/package.nix b/pkgs/by-name/gr/grav/package.nix
index 503e7363595e..d44810de6a92 100644
--- a/pkgs/by-name/gr/grav/package.nix
+++ b/pkgs/by-name/gr/grav/package.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "1.7.53.3";
+  version = "1.7.53.5";
 in
 stdenvNoCC.mkDerivation {
   pname = "grav";
@@ -17,7 +17,7 @@ stdenvNoCC.mkDerivation {
   # nixpkgs-update: no auto update
   src = fetchzip {
     url = "https://github.com/getgrav/grav/releases/download/${version}/grav-admin-v${version}.zip";
-    hash = "sha256-O8XhzwCeaJI8Bu5ra5VqR7UGUyLzUl37FLAdLlNlzhI=";
+    hash = "sha256-eACObEwVHcQHJMKGY531jLxbY5Nqw8DNmFrzMs6cm+Y=";
   };
 
   patches = [
