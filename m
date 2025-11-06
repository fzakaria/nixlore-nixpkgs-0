From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shopify-cli: 3.86.1 -> 3.88.1
Date: Thu, 06 Nov 2025 16:59:20 +0000
Message-ID: <459208.patch.74e0768efb83@nixpkgs.nixlore.dev>
In-Reply-To: <459208@nixpkgs.nixlore.dev>
References: <459208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459208/commits/74e0768efb83bf00360e376e7e2d83fbd19ca8e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shopify-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shopify-cli/package.nix b/pkgs/by-name/sh/shopify-cli/package.nix
index dc3ed41f84bd..11449feb53d3 100644
--- a/pkgs/by-name/sh/shopify-cli/package.nix
+++ b/pkgs/by-name/sh/shopify-cli/package.nix
@@ -11,19 +11,19 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "shopify";
-  version = "3.86.1";
+  version = "3.88.1";
 
   src = fetchFromGitHub {
     owner = "shopify";
     repo = "cli";
     tag = finalAttrs.version;
-    hash = "sha256-wEddzW5/+qdtNTxdUs7YEA5vk6/KjrVOgWvIeo0o2ww=";
+    hash = "sha256-G4sk0V//JcJ+z3EdWsh+VDSJl102Ww9bgohdgxmUQ+0=";
   };
 
   pnpmDeps = pnpm.fetchDeps {
     inherit (finalAttrs) pname version src;
     fetcherVersion = 2;
-    hash = "sha256-JhyZpkrp78FECH6UKYYuhWF2w/mYW1BQG5FIsWh5GRE=";
+    hash = "sha256-l+Hw5n8AqdQimPQFkN92LVhH6zFlyJped6UD69lQ+vg=";
   };
 
   nativeBuildInputs = [
