From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] civicrm: 6.18.0 -> 6.19.1
Date: Thu, 17 Sep 2026 23:37:22 +0000
Message-ID: <564378.patch.4b1789543091@nixpkgs.nixlore.dev>
In-Reply-To: <564378@nixpkgs.nixlore.dev>
References: <564378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564378/commits/4b1789543091a2824b824a626ff6b5695d9a3c1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/civicrm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/civicrm/package.nix b/pkgs/by-name/ci/civicrm/package.nix
index 0eba8c79ada7..4f54a6861472 100644
--- a/pkgs/by-name/ci/civicrm/package.nix
+++ b/pkgs/by-name/ci/civicrm/package.nix
@@ -5,7 +5,7 @@
 }:
 php.buildComposerProject2 (finalAttrs: {
   pname = "civicrm-core";
-  version = "6.18.0";
+  version = "6.19.1";
   __structuredAttrs = true;
   strictDeps = true;
   dontUnpack = false;
@@ -14,10 +14,10 @@ php.buildComposerProject2 (finalAttrs: {
     owner = "civicrm";
     repo = "civicrm-core";
     tag = finalAttrs.version;
-    hash = "sha256-qVTkwiP3FAl9b1AqHMbTG9Fp8UPaatjIvJQkROHY2t4=";
+    hash = "sha256-kk2q9aHP2XGcZGkNbsWsVEvAoS24AEKPzS9K9jY5taM=";
   };
 
-  vendorHash = "sha256-Yp+pWbsFytydBZtxR1HIJVohWq3O//3SbVyysrQKIxc=";
+  vendorHash = "sha256-t4JgbHhZIEGVyzvCofWPTpSEvP+kKuTwfGAnZJtEkFA=";
 
   installPhase = ''
     runHook preInstall
