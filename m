From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapret2: 1.0.5.2 -> 1.0.6
Date: Wed, 21 Oct 2026 13:45:24 +0000
Message-ID: <576841.patch.da9416537dc3@nixpkgs.nixlore.dev>
In-Reply-To: <576841@nixpkgs.nixlore.dev>
References: <576841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576841/commits/da9416537dc359e3838712cd448e58435095d4d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapret2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zapret2/package.nix b/pkgs/by-name/za/zapret2/package.nix
index ff199d44b320..e0383c1c1b49 100644
--- a/pkgs/by-name/za/zapret2/package.nix
+++ b/pkgs/by-name/za/zapret2/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zapret2";
-  version = "1.0.5.2";
+  version = "1.0.6";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "bol-van";
     repo = "zapret2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cG/A5fC4s8m7Tvx9KiYnSgRXWZmyZ6TuoXqiPuZZrmk=";
+    hash = "sha256-hDETz/EFqrIbtgg8cv0tK+yTsrN+dnkd3oobHmBBmRA=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
