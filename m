From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] velocity: 3.4.0-unstable-2025-08-14 -> 3.4.0-unstable-2025-08-31
Date: Tue, 02 Sep 2025 10:03:05 +0000
Message-ID: <439491.patch.345adbf7550e@nixpkgs.nixlore.dev>
In-Reply-To: <439491@nixpkgs.nixlore.dev>
References: <439491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439491/commits/345adbf7550ebf1ed35d0abc765d170d1b59c222
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/velocity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/velocity/package.nix b/pkgs/by-name/ve/velocity/package.nix
index 55c02819fc71..0b90228fd7ea 100644
--- a/pkgs/by-name/ve/velocity/package.nix
+++ b/pkgs/by-name/ve/velocity/package.nix
@@ -35,13 +35,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "velocity";
-  version = "3.4.0-unstable-2025-08-14";
+  version = "3.4.0-unstable-2025-08-31";
 
   src = fetchFromGitHub {
     owner = "PaperMC";
     repo = "Velocity";
-    rev = "d2d333a958af801a7b09465aa7402b0f7857aeb2";
-    hash = "sha256-jdYcUZxdn8Q4A884jA5olrodJvzfIUCl8MwDsps4Pg4=";
+    rev = "bfd15e1a816b0928d51abef03333166ecc225358";
+    hash = "sha256-+BM+oaV+CjqOErSl03nDYh9kKxq2gz/orsi66+Cn3xk=";
   };
 
   nativeBuildInputs = [
