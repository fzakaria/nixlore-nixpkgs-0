From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turborepo-remote-cache: 3.0.4 -> 3.0.5
Date: Mon, 07 Dec 2026 10:45:56 +0000
Message-ID: <598706.patch.bb766380ee25@nixpkgs.nixlore.dev>
In-Reply-To: <598706@nixpkgs.nixlore.dev>
References: <598706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598706/commits/bb766380ee25eb2a42ecce9f450ddcaa7c0bbacd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turborepo-remote-cache/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/turborepo-remote-cache/package.nix b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
index dea5b76038de..6cf1de672e48 100644
--- a/pkgs/by-name/tu/turborepo-remote-cache/package.nix
+++ b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
@@ -13,13 +13,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "turborepo-remote-cache";
-  version = "3.0.4";
+  version = "3.0.5";
 
   src = fetchFromGitHub {
     owner = "ducktors";
     repo = "turborepo-remote-cache";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6JnOc1J9IgMIoSod5+2BIO4DFvW2ZxOkZ3qgqRdnYys=";
+    hash = "sha256-nT5GUU+uCTjJpoy/tR3LQ9S0T1DogV7W8yen6HW77v4=";
   };
 
   pnpmDeps = fetchPnpmDeps {
