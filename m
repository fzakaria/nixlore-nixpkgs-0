From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passless: 0.18.1 -> 0.20.2
Date: Mon, 07 Sep 2026 20:32:51 +0000
Message-ID: <561020.patch.97f7743ded5b@nixpkgs.nixlore.dev>
In-Reply-To: <561020@nixpkgs.nixlore.dev>
References: <561020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561020/commits/97f7743ded5bba0fd0fb95a4de87672f84187a23
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/passless/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/passless/package.nix b/pkgs/by-name/pa/passless/package.nix
index af2638f65c57..3288910b03f3 100644
--- a/pkgs/by-name/pa/passless/package.nix
+++ b/pkgs/by-name/pa/passless/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "passless";
-  version = "0.18.1";
+  version = "0.20.2";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "pando85";
     repo = "passless";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Av92NBT8ZX8TSY448HV4AvdfsWL7v0nMdhZWkHdL+3k=";
+    hash = "sha256-Yu1/1r7Eey2Z0SXlpMYGZYZ97Bvf+s200rmGFSz+6Jw=";
   };
 
-  cargoHash = "sha256-q/7yHUp6B6OcXzgvoOr9zeWYxiho19J9Rq8VwbOI+Js=";
+  cargoHash = "sha256-dAt4Nb1IgUMGCazasXQopYkE1K4/u42o1TsX1RFcEDQ=";
 
   nativeBuildInputs = [
     pkg-config
