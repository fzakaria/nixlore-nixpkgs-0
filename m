From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openblas: add strictDeps
Date: Tue, 26 May 2026 09:54:14 +0000
Message-ID: <524392.patch.39fffafc9b76@nixpkgs.nixlore.dev>
In-Reply-To: <524392@nixpkgs.nixlore.dev>
References: <524392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524392/commits/39fffafc9b765fb4504b86471288225289fe17f1
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/openblas/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 1539e61e05c2..a1e701260a12 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -217,6 +217,8 @@ stdenv.mkDerivation (finalAttrs: {
     "trivialautovarinit"
   ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
   ];
