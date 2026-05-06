From: "Roman" <roman@lerchster.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] proton-cli: 1.8.0 -> 1.9.0
Date: Wed, 06 May 2026 21:01:02 +0000
Message-ID: <517435.patch.97c4ea081243@nixpkgs.nixlore.dev>
In-Reply-To: <517435@nixpkgs.nixlore.dev>
References: <517435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517435/commits/97c4ea081243c5bce92686cde0d7717477360b76
X-GitHub-Login: roman-16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-cli/package.nix b/pkgs/by-name/pr/proton-cli/package.nix
index 2344875ecc34..4cc155068976 100644
--- a/pkgs/by-name/pr/proton-cli/package.nix
+++ b/pkgs/by-name/pr/proton-cli/package.nix
@@ -13,7 +13,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "proton-cli";
-  version = "1.8.0";
+  version = "1.9.0";
 
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ buildGoModule (finalAttrs: {
     owner = "roman-16";
     repo = "proton-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pEQfLb17RfRe6GwE7NnMpIamabYtM/lkknDWWpHgVsU=";
+    hash = "sha256-0IVWoDUHXvJusFceerlz5DgifFme9PN/NaAdwwwkCK4=";
   };
 
   vendorHash = "sha256-H4q7b+NfiktjWRyStV9/lXF9fuAkApepq6l6CNV/5co=";
