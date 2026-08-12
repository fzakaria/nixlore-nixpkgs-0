From: "phluxjr" <noreply@phluxjr.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] confy-tui: 3.1.0 -> 3.1.1
Date: Wed, 12 Aug 2026 03:13:19 +0000
Message-ID: <551726.patch.d14f4174c601@nixpkgs.nixlore.dev>
In-Reply-To: <551726@nixpkgs.nixlore.dev>
References: <551726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551726/commits/d14f4174c601a2d1d19172b36c2e77bf0d877813
X-GitHub-Login: phluxjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/confy-tui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/confy-tui/package.nix b/pkgs/by-name/co/confy-tui/package.nix
index 396f103d9b33..323ab728f753 100644
--- a/pkgs/by-name/co/confy-tui/package.nix
+++ b/pkgs/by-name/co/confy-tui/package.nix
@@ -6,7 +6,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "confy-tui";
-  version = "3.1.0";
+  version = "3.1.1";
 
   __structuredAttrs = true;
 
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "phluxjr";
     repo = "confy";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-nm7ghQ3SbcGXr/cVeCZCI0h9EbvrrMc9/lLP7Rs59Uw=";
+    hash = "sha256-SFcRMJn8AfNdLnBHEDQ9MVUiTo/8wmtEWwCKMgLTo74=";
   };
 
   cargoHash = "sha256-E4AK2WLwr7GEexM8JncfHoSBQxQ1OuCkro9jEq+9I4s=";
