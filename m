From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fresh-editor: 0.5.2 -> 0.5.3
Date: Tue, 13 Oct 2026 18:36:58 +0000
Message-ID: <573712.patch.8c767ca26781@nixpkgs.nixlore.dev>
In-Reply-To: <573712@nixpkgs.nixlore.dev>
References: <573712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573712/commits/8c767ca26781499ee0baf90698a9a6032b9c1691
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fresh-editor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
index 863a11f418a6..7bf90f9d5910 100644
--- a/pkgs/by-name/fr/fresh-editor/package.nix
+++ b/pkgs/by-name/fr/fresh-editor/package.nix
@@ -13,16 +13,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fresh";
-  version = "0.5.2";
+  version = "0.5.3";
 
   src = fetchFromGitHub {
     owner = "sinelaw";
     repo = "fresh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g+G/g7Q5jFl7CPsodHQPBimg99BHXiezW01hYLfwI8c=";
+    hash = "sha256-BherBpkukiGikcvCo/ursft2T7WEljXHFjM9xTrm8pA=";
   };
 
-  cargoHash = "sha256-Q4Vf8i8jOr6H1rYXiQHc7TAckzk49512THkjDgKiPes=";
+  cargoHash = "sha256-81wwGMtF2Phj+t4xUKBiBfN9DdSyL5gQVg8iC2RY1Gc=";
 
   __structuredAttrs = true;
 
