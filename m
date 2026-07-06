From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rlottie: 0.2-unstable-2025-10-01 -> 0.2-unstable-2026-07-03
Date: Mon, 06 Jul 2026 19:34:40 +0000
Message-ID: <539054.patch.6962c72f2e39@nixpkgs.nixlore.dev>
In-Reply-To: <539054@nixpkgs.nixlore.dev>
References: <539054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539054/commits/6962c72f2e397b4cdeeca721c41c804dbfa41fdc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Address #528263 on master

(cherry picked from commit d4f1ca8da3958ded89d748fff18b2125f18b7029)
---
 pkgs/by-name/rl/rlottie/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rl/rlottie/package.nix b/pkgs/by-name/rl/rlottie/package.nix
index af12470f0f6f..f1c415592b5c 100644
--- a/pkgs/by-name/rl/rlottie/package.nix
+++ b/pkgs/by-name/rl/rlottie/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation {
   pname = "rlottie";
-  version = "0.2-unstable-2025-10-01";
+  version = "0.2-unstable-2026-07-03";
 
   src = fetchFromGitHub {
     owner = "Samsung";
     repo = "rlottie";
-    rev = "671c561130ead1c6e44805a7ec1263573a3440fd";
-    hash = "sha256-od3zatv4ZxUIoLkwy0TT8lAsDcjoPS4plci+ZDyz34Y=";
+    rev = "f487eff2f8086b84ae1c7faa0418abec909e874b";
+    hash = "sha256-/Sv5qX1V6VltJN0+bkKU2utaj8Yw1owb0KjJFWv41Js=";
   };
 
   nativeBuildInputs = [
