From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-check-deps: 0-unstable-2025-04-09 -> 0-unstable-2026-08-17
Date: Fri, 06 Nov 2026 14:37:22 +0000
Message-ID: <584036.patch.e9e5479678ed@nixpkgs.nixlore.dev>
In-Reply-To: <584036@nixpkgs.nixlore.dev>
References: <584036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584036/commits/e9e5479678edeba7a031e1d1c73e47ead6efdcae
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ni/nix-check-deps/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ni/nix-check-deps/package.nix b/pkgs/by-name/ni/nix-check-deps/package.nix
index 7b9831d97a99..5c3f6e4a3706 100644
--- a/pkgs/by-name/ni/nix-check-deps/package.nix
+++ b/pkgs/by-name/ni/nix-check-deps/package.nix
@@ -7,22 +7,22 @@
 
 rustPlatform.buildRustPackage {
   pname = "nix-check-deps";
-  version = "0-unstable-2025-04-09";
+  version = "0-unstable-2026-08-17";
 
   src = fetchFromGitHub {
     owner = "GrimmTheShrimp";
     repo = "nix-check-deps";
-    rev = "263701905ec40a19c52d23d0fdceb1126e20c99e";
-    hash = "sha256-RaPk8Cd5ovskxFFvFd0+auIopCo1YHyH+6199qK+d18=";
+    rev = "8012947337c0be458524153917b8f1b4e44dab0b";
+    hash = "sha256-CJZRpEizw1x07WA5hpOqQePcxM2SzPox2woe5iGv8/I=";
   };
 
-  cargoHash = "sha256-1fazKGz3PtyTvcIW+PY/LwYc6JlErSO9ZFisTUXJdhc=";
+  cargoHash = "sha256-FUwPRbFpKXz/qAyj2oK+NGidD1E08vKqQ/5F4qQVwSk=";
 
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
     description = "Scan nix packages for unused buildInputs";
-    homepage = "https://github.com/LordGrimmauld/nix-check-deps";
+    homepage = "https://github.com/GrimmTheShrimp/nix-check-deps";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
     mainProgram = "nix-check-deps";
