From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/48] pint: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:31 +0000
Message-ID: <571819.patch.4cff5d5c83c0@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/4cff5d5c83c04f8a7ccd63bdbbec9065f8a3a306
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pint/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pi/pint/package.nix b/pkgs/by-name/pi/pint/package.nix
index 73cab084773d..1a0962ddbfbf 100644
--- a/pkgs/by-name/pi/pint/package.nix
+++ b/pkgs/by-name/pi/pint/package.nix
@@ -17,7 +17,6 @@ buildGoModule (finalAttrs: {
   version = "0.87.0";
 
   __structuredAttrs = true;
-  strictDeps = true;
   # required for tests
   __darwinAllowLocalNetworking = true;
 
