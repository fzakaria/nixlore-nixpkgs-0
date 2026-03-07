From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svgo: 4.0.0 -> 4.0.1
Date: Sat, 07 Mar 2026 19:00:11 +0000
Message-ID: <497672.patch.68c1e08b309b@nixpkgs.nixlore.dev>
In-Reply-To: <497672@nixpkgs.nixlore.dev>
References: <497672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497672/commits/68c1e08b309b5fc7c3ecb97216e9784c05b539fc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/svg/svgo/releases/tag/v4.0.1
https://github.com/svg/svgo/security/advisories/GHSA-xpqw-6gx7-v673

Fixes: CVE-2026-29074
(cherry picked from commit ff2bf86c752d862808a9b6eddd71e655d9695ab2)
---
 pkgs/by-name/sv/svgo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sv/svgo/package.nix b/pkgs/by-name/sv/svgo/package.nix
index 2cd74ca00403..f691b0adcd61 100644
--- a/pkgs/by-name/sv/svgo/package.nix
+++ b/pkgs/by-name/sv/svgo/package.nix
@@ -12,20 +12,20 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "svgo";
-  version = "4.0.0";
+  version = "4.0.1";
 
   src = fetchFromGitHub {
     owner = "svg";
     repo = "svgo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eSttRNHxcZquIxrTogk+7YS7rhp083qnOwJI71cmO20=";
+    hash = "sha256-HYI3E14MN0XhREQMYkhLB1gZOBtrpjayC1RyVEhvkOU=";
   };
 
   missingHashes = ./missing-hashes.json;
 
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-DrIbnm0TWviCfylCI/12XYsx7YOIk7JFVV18Q4dImwU=";
+    hash = "sha256-oBWUTYlMa3wi7TYAOTXSNBbSMiAZI6APXZvPyQzoPbM=";
   };
 
   nativeBuildInputs = [
