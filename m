From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapret2: 1.0.7 -> 1.0.8
Date: Wed, 25 Nov 2026 13:55:59 +0000
Message-ID: <593078.patch.d8ce6f54b4d4@nixpkgs.nixlore.dev>
In-Reply-To: <593078@nixpkgs.nixlore.dev>
References: <593078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593078/commits/d8ce6f54b4d4e560d92561552412cbad99ad85d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapret2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zapret2/package.nix b/pkgs/by-name/za/zapret2/package.nix
index 86d4e9611bd6..0210ce919024 100644
--- a/pkgs/by-name/za/zapret2/package.nix
+++ b/pkgs/by-name/za/zapret2/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zapret2";
-  version = "1.0.7";
+  version = "1.0.8";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "bol-van";
     repo = "zapret2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/zyxOmbpEsUJQ5u2JDCrBnK/zaP+DRgxorN1Yq+WeV0=";
+    hash = "sha256-KyDGFEGYk5w/CT9feikjI0mAe/Sdf3tY68Zi9CdQ/04=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
