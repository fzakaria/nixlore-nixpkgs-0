From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swc: 0.91.495 -> 0.129.2
Date: Sat, 07 Nov 2026 17:35:31 +0000
Message-ID: <584593.patch.6eef0ca46970@nixpkgs.nixlore.dev>
In-Reply-To: <584593@nixpkgs.nixlore.dev>
References: <584593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584593/commits/6eef0ca46970a5cabaddfe8f0d1e8e42fc405c0a
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/swc/package.nix b/pkgs/by-name/sw/swc/package.nix
index 855b82cf916c..9b2d1b6742a7 100644
--- a/pkgs/by-name/sw/swc/package.nix
+++ b/pkgs/by-name/sw/swc/package.nix
@@ -6,15 +6,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "swc";
-  version = "0.91.495";
+  version = "0.129.2";
 
   src = fetchCrate {
     pname = "swc_cli";
     inherit (finalAttrs) version;
-    hash = "sha256-th+VLeKdTqyAjyRer0GeGLprBX0XhYTd9F7kwBDrzLo=";
+    hash = "sha256-F//H0Vuw1NqP15NLh72f+njgi0FmBLN5ihdjN/B/enE=";
   };
 
-  cargoHash = "sha256-mIFZ9F0XS16OGSQlzu7H2wQZN4YUEKJlK+KHmkrc12w=";
+  cargoHash = "sha256-BggbiGvGRjX9u4lvAq4z3ZmWk/hN0fPADAu0R2mK8XE=";
 
   # swc depends on nightly features
   env.RUSTC_BOOTSTRAP = 1;
