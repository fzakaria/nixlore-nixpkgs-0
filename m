From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zaparoo: 2.23.0 -> 2.23.1
Date: Wed, 25 Nov 2026 09:00:31 +0000
Message-ID: <592939.patch.3ca0afd45e2d@nixpkgs.nixlore.dev>
In-Reply-To: <592939@nixpkgs.nixlore.dev>
References: <592939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592939/commits/3ca0afd45e2d1506249c81a9484a7ecd343de61b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zaparoo/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/za/zaparoo/package.nix b/pkgs/by-name/za/zaparoo/package.nix
index 672e6d7ab738..ad3881075b8c 100644
--- a/pkgs/by-name/za/zaparoo/package.nix
+++ b/pkgs/by-name/za/zaparoo/package.nix
@@ -17,21 +17,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "zaparoo";
-  version = "2.23.0";
+  version = "2.23.1";
 
   src = fetchFromGitHub {
     owner = "ZaparooProject";
     repo = "zaparoo-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hcHnOK9XkWBWfteOnGHN9Axrys+Ccmzk1uFUkd0Dvog=";
+    hash = "sha256-CRsN1H63IdrukVtGWGefjOfLOqCcTEaey7w2QBlulBs=";
   };
 
   patches = [
-    # Report the install as managed by a package manager, so it doesn't offer to replace itself
-    (fetchpatch {
-      url = "https://github.com/ZaparooProject/zaparoo-core/commit/aec6bfb003a671484a80baea86e66acfffe0fcb2.patch";
-      hash = "sha256-ZSKgm6stLmKTRcxohGj/gz2KqxGHYIXpmKfJX272UmM=";
-    })
   ];
 
   vendorHash = "sha256-Cc1FkZrH9pfm4gUKCPOxrrbbQZPJCfp8/18fn/4hSi8=";
