From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] prisma-engines_7: don't build `prisma-fmt`
Date: Thu, 19 Feb 2026 14:31:51 +0000
Message-ID: <492116.patch.eddd212ae7b7@nixpkgs.nixlore.dev>
In-Reply-To: <492116@nixpkgs.nixlore.dev>
References: <492116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492116/commits/eddd212ae7b77a24fb5af2b5194b9e2c3d67181e
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 688c34105ce3ae93675b898f725f8d52d1124bdf)
---
 pkgs/by-name/pr/prisma-engines_7/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pr/prisma-engines_7/package.nix b/pkgs/by-name/pr/prisma-engines_7/package.nix
index bd58699438b9..88164ec1e541 100644
--- a/pkgs/by-name/pr/prisma-engines_7/package.nix
+++ b/pkgs/by-name/pr/prisma-engines_7/package.nix
@@ -42,8 +42,6 @@ rustPlatform.buildRustPackage rec {
   cargoBuildFlags = [
     "-p"
     "schema-engine-cli"
-    "-p"
-    "prisma-fmt"
   ];
 
   # Tests are long to compile
