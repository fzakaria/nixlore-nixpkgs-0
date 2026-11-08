From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tflint: 0.65.0 -> 0.66.0
Date: Sun, 08 Nov 2026 18:59:57 +0000
Message-ID: <585050.patch.16a67ae8300d@nixpkgs.nixlore.dev>
In-Reply-To: <585050@nixpkgs.nixlore.dev>
References: <585050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585050/commits/16a67ae8300d91053a75cd03ac0aafed646cbb9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tflint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tf/tflint/package.nix b/pkgs/by-name/tf/tflint/package.nix
index ddb5c21647c7..49d8b8ca0833 100644
--- a/pkgs/by-name/tf/tflint/package.nix
+++ b/pkgs/by-name/tf/tflint/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tflint";
-  version = "0.65.0";
+  version = "0.66.0";
 
   src = fetchFromGitHub {
     owner = "terraform-linters";
     repo = "tflint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eI2tNhxYMd+jzWvkFkAGWYOEZPd5oJeZc4ap8qg5bMM=";
+    hash = "sha256-vQFqTgLFIkLkCrobcpq5bsK2cAHzejZYiJOYSf0kOvw=";
   };
 
-  vendorHash = "sha256-Rfabyb8HdiMLsH6RiQrMfbtE2TzjnnJbEfm/hnkLTkY=";
+  vendorHash = "sha256-tkazDw40Q/G1jAwyJhkrxChOmyXZyHzcXnHGIiMkPI0=";
 
   doCheck = false;
 
