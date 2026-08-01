From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshamble: 0.3.9 -> 0.3.10
Date: Sat, 01 Aug 2026 11:35:08 +0000
Message-ID: <548054.patch.8da973827ef6@nixpkgs.nixlore.dev>
In-Reply-To: <548054@nixpkgs.nixlore.dev>
References: <548054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548054/commits/8da973827ef660b407ffffb229639fd02d876ee6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sshamble/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ss/sshamble/package.nix b/pkgs/by-name/ss/sshamble/package.nix
index b42a2989fa20..9f89911ab9b3 100644
--- a/pkgs/by-name/ss/sshamble/package.nix
+++ b/pkgs/by-name/ss/sshamble/package.nix
@@ -9,16 +9,16 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "sshamble";
-  version = "0.3.9";
+  version = "0.3.10";
 
   src = fetchFromGitHub {
     owner = "runZeroInc";
     repo = "sshamble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-304OXnCBBPyK7txmnvrkOCu4cfTSSiTpZZh6vOUSufc=";
+    hash = "sha256-ptZePWmFIqBftD+QVy9zPatRThxEOCZwk59eVNDFMn0=";
   };
 
-  vendorHash = "sha256-uVef5OvCYCZvVfWMh0JTYIN5cokqslvQvYoWHHxtd5g=";
+  vendorHash = "sha256-plPV8JZHq2i4Lp1BI5vakOxr9VQJc8MIq8gm3hVTndw=";
 
   # Disabled because tests rely on network requests
   disabledTests = [
