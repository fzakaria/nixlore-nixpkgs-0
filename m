From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomat: 2.14.0 -> 2.15.0
Date: Sun, 25 Oct 2026 05:12:08 +0000
Message-ID: <578631.patch.4bd73d2702d3@nixpkgs.nixlore.dev>
In-Reply-To: <578631@nixpkgs.nixlore.dev>
References: <578631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578631/commits/4bd73d2702d338719c052d5b1047ec764fada9ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tomat/package.nix b/pkgs/by-name/to/tomat/package.nix
index 3fda67532479..d1386a2beedb 100644
--- a/pkgs/by-name/to/tomat/package.nix
+++ b/pkgs/by-name/to/tomat/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tomat";
-  version = "2.14.0";
+  version = "2.15.0";
 
   src = fetchFromGitHub {
     owner = "jolars";
     repo = "tomat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ysLRJqGSmqgADDquGWcqe2fJM9ZLvA6dJsXvLOGj1kY=";
+    hash = "sha256-HZvBCaZRWfjQjUXh5o3JnUUEkvvYaVHcCY7fI4Jv41g=";
   };
 
-  cargoHash = "sha256-W7aE3X+pQ24hrMVfHSrvZh4t0cL1AZlb1SEHC9oM9D4=";
+  cargoHash = "sha256-WXyaHVglRBTpw2M6hZmgNhDOToLmruxKRaNDTjKxVY8=";
 
   nativeBuildInputs = [
     pkg-config
