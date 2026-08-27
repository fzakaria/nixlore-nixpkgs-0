From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balena-cli: 25.2.5 -> 25.2.6
Date: Thu, 27 Aug 2026 03:52:25 +0000
Message-ID: <556905.patch.29998fa53c3e@nixpkgs.nixlore.dev>
In-Reply-To: <556905@nixpkgs.nixlore.dev>
References: <556905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556905/commits/29998fa53c3e6cbd092a05a7017f5e8390de4b3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balena-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/balena-cli/package.nix b/pkgs/by-name/ba/balena-cli/package.nix
index 19614afc1c60..8a9cb2779698 100644
--- a/pkgs/by-name/ba/balena-cli/package.nix
+++ b/pkgs/by-name/ba/balena-cli/package.nix
@@ -13,16 +13,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "balena-cli";
-  version = "25.2.5";
+  version = "25.2.6";
 
   src = fetchFromGitHub {
     owner = "balena-io";
     repo = "balena-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8o06p2tCxqe95kZRaLlybqUGDbMrlRqF+ITQP8CD75I=";
+    hash = "sha256-OnlVd3rcNwc71ZSMrVp41cQdRjLyXdJsl8UuG+lAzsk=";
   };
 
-  npmDepsHash = "sha256-jAG2MXGPqoohfrYkg8lSVQtvD9PBYC1OZLdxR0HS71w=";
+  npmDepsHash = "sha256-BtZysLU3FhPusTpEs3aSVs9qNe0u8p6OTaWDmJGxHAE=";
 
   makeCacheWritable = true;
 
