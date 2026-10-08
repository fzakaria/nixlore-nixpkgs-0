From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] harper: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:31 +0000
Message-ID: <571730.patch.f286ca924b12@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/f286ca924b1250d113f8f8730ccbebc6e1ec1d4a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harper/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ha/harper/package.nix b/pkgs/by-name/ha/harper/package.nix
index d542b271e674..0485b317440e 100644
--- a/pkgs/by-name/ha/harper/package.nix
+++ b/pkgs/by-name/ha/harper/package.nix
@@ -13,7 +13,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "harper";
   version = "2.12.0";
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "Automattic";
