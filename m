From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goshs: 2.1.8 -> 2.1.9
Date: Mon, 23 Nov 2026 14:52:33 +0000
Message-ID: <592149.patch.7b28a1971cbb@nixpkgs.nixlore.dev>
In-Reply-To: <592149@nixpkgs.nixlore.dev>
References: <592149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592149/commits/7b28a1971cbbee1a5ec69ba7da108a70cfe4ebc1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goshs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goshs/package.nix b/pkgs/by-name/go/goshs/package.nix
index df8bece50309..1ec9eebfa763 100644
--- a/pkgs/by-name/go/goshs/package.nix
+++ b/pkgs/by-name/go/goshs/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "goshs";
-  version = "2.1.8";
+  version = "2.1.9";
 
   src = fetchFromGitHub {
     owner = "goshs-labs";
     repo = "goshs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KUgP6uvFHbPPkeaNyG5A6EXZ42zTdze/xsJerCLMfWE=";
+    hash = "sha256-btfpsPPZyqzs+UkBDT5moOflvN+2eBFWWvpPVPYM0i4=";
   };
 
-  vendorHash = "sha256-5SRcZG8FRVrQKG0AduNB2cR9VQXiepaAR68sWpjP33A=";
+  vendorHash = "sha256-ygqRXxPD5gpaZU9xkQVo5bnLDOOIDw73kY0pCjxkhAM=";
 
   patches = [
     # No upstream fix yet; remove when updating to a release that uses goldmark 1.7.17 or later.
