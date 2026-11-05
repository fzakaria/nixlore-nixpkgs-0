From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapret2: 1.0.6 -> 1.0.7
Date: Thu, 05 Nov 2026 09:45:37 +0000
Message-ID: <583541.patch.98528e03be17@nixpkgs.nixlore.dev>
In-Reply-To: <583541@nixpkgs.nixlore.dev>
References: <583541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583541/commits/98528e03be17559009090a650753e30622c1a562
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapret2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zapret2/package.nix b/pkgs/by-name/za/zapret2/package.nix
index e0383c1c1b49..86d4e9611bd6 100644
--- a/pkgs/by-name/za/zapret2/package.nix
+++ b/pkgs/by-name/za/zapret2/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zapret2";
-  version = "1.0.6";
+  version = "1.0.7";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "bol-van";
     repo = "zapret2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hDETz/EFqrIbtgg8cv0tK+yTsrN+dnkd3oobHmBBmRA=";
+    hash = "sha256-/zyxOmbpEsUJQ5u2JDCrBnK/zaP+DRgxorN1Yq+WeV0=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
