From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonfire-nvr: 0.7.32 -> 0.7.33
Date: Fri, 09 Oct 2026 01:46:52 +0000
Message-ID: <571949.patch.283371ff5477@nixpkgs.nixlore.dev>
In-Reply-To: <571949@nixpkgs.nixlore.dev>
References: <571949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571949/commits/283371ff5477b9ee9082c913a41775ad82ae46ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moonfire-nvr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/moonfire-nvr/package.nix b/pkgs/by-name/mo/moonfire-nvr/package.nix
index 4f4687f119b2..1f3f249f3dcd 100644
--- a/pkgs/by-name/mo/moonfire-nvr/package.nix
+++ b/pkgs/by-name/mo/moonfire-nvr/package.nix
@@ -14,18 +14,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "moonfire-nvr";
-  version = "0.7.32";
+  version = "0.7.33";
 
   src = fetchFromGitHub {
     owner = "scottlamb";
     repo = "moonfire-nvr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TPyH7kbI09qkwT1Y6vJussYRSpUH12rLWK+ruXrI/Ts=";
+    hash = "sha256-nqemseOqkEIrh2WhuRNHY375Y7w7lqUAPYeAZq4WWyw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/server";
 
-  cargoHash = "sha256-4/jit53vE2D8BMulFEChv+KRImKzjvIczmZgP90KZRI=";
+  cargoHash = "sha256-5caBXqy95K/ljrKL4/TKBQpi9cTCmu45ZhRShD1Zg3c=";
 
   env.VERSION = "v${finalAttrs.version}";
 
