From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gg-jj: 0.39.1 -> 0.46.0
Date: Sun, 13 Sep 2026 04:06:59 +0000
Message-ID: <562768.patch.794e153f1e40@nixpkgs.nixlore.dev>
In-Reply-To: <562768@nixpkgs.nixlore.dev>
References: <562768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562768/commits/794e153f1e401ff1ee06abb143a608077c93cefb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gg/gg-jj/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gg/gg-jj/package.nix b/pkgs/by-name/gg/gg-jj/package.nix
index 4a7250cd11ff..bb5ba388c646 100644
--- a/pkgs/by-name/gg/gg-jj/package.nix
+++ b/pkgs/by-name/gg/gg-jj/package.nix
@@ -18,16 +18,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gg";
-  version = "0.39.1";
+  version = "0.46.0";
 
   src = fetchFromGitHub {
     owner = "gulbanana";
     repo = "gg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0f1MM9iXjYuj7Anu6TMVtAjo3fg0IeOyrKfpeODrvA8=";
+    hash = "sha256-Y03LJeC9SpNmu4FUX2el5C4irjXjoJ3h6cwY7y3mQWg=";
   };
 
-  cargoHash = "sha256-oDAA4lFfp/zMQ2gm595OgnNyP3tiPSC1M0hiozOH/ss=";
+  cargoHash = "sha256-DzMvX8Lc/a11yFbLeX3gcxPzCERwqOOu1AIskrTNOcs=";
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs)
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       src
       patches
       ;
-    hash = "sha256-aZSBKEVftMfPuIOnwc/ykbjdmb3Np+gJl1Jq9yv4pck=";
+    hash = "sha256-GSt8wQUFy7z/1jg8qxErJXWB27MVfR4oKMPtYc/lqVk=";
   };
 
   nativeBuildInputs = [
