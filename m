From: "Dmitry Skibitsky" <dmitryskibitsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotifast: 0.13.0 -> 0.13.1
Date: Wed, 14 Oct 2026 07:54:31 +0000
Message-ID: <573924.patch.3ef19d1db016@nixpkgs.nixlore.dev>
In-Reply-To: <573924@nixpkgs.nixlore.dev>
References: <573924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573924/commits/3ef19d1db016eb88fda8fc776499a25b3ea86c18
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/crmne/spotifast/releases/tag/v0.13.1
Diff: https://github.com/crmne/spotifast/compare/v0.13.0...v0.13.1

Assisted-by: Claude Sonnet 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/sp/spotifast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix
index 6c69c57b8d70..d9c5ebf066d7 100644
--- a/pkgs/by-name/sp/spotifast/package.nix
+++ b/pkgs/by-name/sp/spotifast/package.nix
@@ -37,7 +37,7 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "spotifast";
-  version = "0.13.0";
+  version = "0.13.1";
 
   __structuredAttrs = true;
 
@@ -45,10 +45,10 @@ rustPlatform.buildRustPackage rec {
     owner = "crmne";
     repo = "spotifast";
     tag = "v${version}";
-    hash = "sha256-Jy/9CN++s8SN0Tg/LS6QjEbnxrczebNhGmtKj6Txgl8=";
+    hash = "sha256-hriTJFkmL8evY1BtilPP8m642dv6NbOURKk6ORydkyM=";
   };
 
-  cargoHash = "sha256-tOBb0ur8HPvjZJQJs2NeDWnQABZpYyRt6sqKcYujzUw=";
+  cargoHash = "sha256-FFlzXvvvae4azpOtVXD+zckwHH/9Bkckb4gSaUcO2jI=";
 
   # projectm-sys only searches lib, while CMake may otherwise install to lib64.
   postPatch = ''
