From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipsw: 3.1.736 -> 3.1.745
Date: Wed, 11 Nov 2026 18:10:13 +0000
Message-ID: <586833.patch.460200bb623a@nixpkgs.nixlore.dev>
In-Reply-To: <586833@nixpkgs.nixlore.dev>
References: <586833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586833/commits/460200bb623ac0b4415d9df5d99a5ce01daa3065
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipsw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipsw/package.nix b/pkgs/by-name/ip/ipsw/package.nix
index 9b9ed2e803fa..1db1db39a9bc 100644
--- a/pkgs/by-name/ip/ipsw/package.nix
+++ b/pkgs/by-name/ip/ipsw/package.nix
@@ -6,21 +6,21 @@
 }:
 
 buildGoModule (finalAttrs: {
-  version = "3.1.736";
+  version = "3.1.745";
   pname = "ipsw";
 
   src = fetchFromGitHub {
     owner = "blacktop";
     repo = "ipsw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HTPGSycl1HAGqxHZWPwJ5l518/57i0qI5O5NMuvEyxw=";
+    hash = "sha256-YnljQqH2qhHCT4ucVkBK/JhnAhu9jK177AC+1vlCggg=";
   };
 
   # Files behind the `sandbox` build tag import the closed-source pkg/sandbox,
   # which is not in the repository. `go mod vendor` resolves the imports of
   # every build tag and fails; `go mod download` does not.
   proxyVendor = true;
-  vendorHash = "sha256-zj9iBRWjYdX2uZ2r9ebe4oUT89hTfO8RICEPK05Vpeo=";
+  vendorHash = "sha256-iCf0QFon23Hb7aB6flOj/XQ0u/a0sWXZvzRFArf1wi8=";
 
   ldflags = [
     "-s"
