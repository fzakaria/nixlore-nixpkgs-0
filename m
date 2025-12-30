From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.f3d: fix src hash
Date: Tue, 30 Dec 2025 19:41:23 +0000
Message-ID: <475387.patch.3095b73c2fb2@nixpkgs.nixlore.dev>
In-Reply-To: <475387@nixpkgs.nixlore.dev>
References: <475387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475387/commits/3095b73c2fb2e5d9450c6f0c7c2e64da6de09890
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256-nZXz5FiGAcDqTi5hlSH7rq2QazhqYg1IoNDog35dygA= -> sha256-ej4rbsTDvaVpFZCeYlOOBq6r9PGMESFcXcV6dqx+Hbw=
---
 pkgs/by-name/f3/f3d/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/f3/f3d/package.nix b/pkgs/by-name/f3/f3d/package.nix
index 2c5f0895bd9b..1a1eedfbe05c 100644
--- a/pkgs/by-name/f3/f3d/package.nix
+++ b/pkgs/by-name/f3/f3d/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     owner = "f3d-app";
     repo = "f3d";
     tag = "v${version}";
-    hash = "sha256-nZXz5FiGAcDqTi5hlSH7rq2QazhqYg1IoNDog35dygA=";
+    hash = "sha256-ej4rbsTDvaVpFZCeYlOOBq6r9PGMESFcXcV6dqx+Hbw=";
   };
 
   nativeBuildInputs = [
