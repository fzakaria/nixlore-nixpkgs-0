From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-cli: 2.0.8 -> 2.0.9
Date: Thu, 01 Oct 2026 11:58:36 +0000
Message-ID: <568999.patch.9c5874b2a46d@nixpkgs.nixlore.dev>
In-Reply-To: <568999@nixpkgs.nixlore.dev>
References: <568999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568999/commits/9c5874b2a46d61891aecfce49677feecf7e6ba33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-cli/package.nix b/pkgs/by-name/mo/mongodb-cli/package.nix
index aa73ce5ca53b..18df38f16a63 100644
--- a/pkgs/by-name/mo/mongodb-cli/package.nix
+++ b/pkgs/by-name/mo/mongodb-cli/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "mongodb-cli";
-  version = "2.0.8";
+  version = "2.0.9";
 
   src = fetchFromGitHub {
     owner = "mongodb";
     repo = "mongodb-cli";
     tag = "mongocli/v${finalAttrs.version}";
-    hash = "sha256-pSxIOiow1G1CQ/lJnmtyVPQdukRDczkbjajblbymcVM=";
+    hash = "sha256-0d4sWiq7/fPxuaiNyPmbmCsbSkAUyxM9rbcncCReSfg=";
   };
 
   vendorHash = "sha256-F+WP6/QCQTb19b8LX1CnOJuPSJMmbY3HIgyPQfjVrKE=";
