From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] openlogi: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:51 +0000
Message-ID: <571730.patch.bf173a570a56@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/bf173a570a5694dd347c9637365d9ff75ff3b05d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openlogi/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/op/openlogi/package.nix b/pkgs/by-name/op/openlogi/package.nix
index 3e1aedaf5267..41143a9c5186 100644
--- a/pkgs/by-name/op/openlogi/package.nix
+++ b/pkgs/by-name/op/openlogi/package.nix
@@ -36,7 +36,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "openlogi";
   version = "0.6.25";
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
