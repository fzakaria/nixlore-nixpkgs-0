From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] mdctags: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:41 +0000
Message-ID: <571730.patch.da712d3b699b@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/da712d3b699bc239359719bd265d4010d2681599
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdctags/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/md/mdctags/package.nix b/pkgs/by-name/md/mdctags/package.nix
index ae7117a5febd..69f25d32c4e2 100644
--- a/pkgs/by-name/md/mdctags/package.nix
+++ b/pkgs/by-name/md/mdctags/package.nix
@@ -8,7 +8,6 @@ rustPlatform.buildRustPackage {
   pname = "mdctags";
   version = "0.1.0-unstable-2020-07-11"; # v0.1.0 does not build with our rust version
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
