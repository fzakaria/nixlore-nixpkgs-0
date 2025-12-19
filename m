From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] prisma-engines_7: don't build `prisma-fmt`
Date: Fri, 19 Dec 2025 13:19:35 +0000
Message-ID: <472380.patch.688c34105ce3@nixpkgs.nixlore.dev>
In-Reply-To: <472380@nixpkgs.nixlore.dev>
References: <472380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472380/commits/688c34105ce3ae93675b898f725f8d52d1124bdf
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
