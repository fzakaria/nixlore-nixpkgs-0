From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pegasus-frontend: 0-unstable-2026-10-29 -> 0-unstable-2026-11-11
Date: Fri, 20 Nov 2026 17:17:25 +0000
Message-ID: <590926.patch.734db9cbc313@nixpkgs.nixlore.dev>
In-Reply-To: <590926@nixpkgs.nixlore.dev>
References: <590926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590926/commits/734db9cbc31333f21b76fead589126508ae9ad68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pegasus-frontend/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/pegasus-frontend/package.nix b/pkgs/by-name/pe/pegasus-frontend/package.nix
index e8ca9332f030..24669ee63363 100644
--- a/pkgs/by-name/pe/pegasus-frontend/package.nix
+++ b/pkgs/by-name/pe/pegasus-frontend/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pegasus-frontend";
-  version = "0-unstable-2026-10-29";
+  version = "0-unstable-2026-11-11";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -19,8 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "mmatyas";
     repo = "pegasus-frontend";
-    rev = "2a13b4f49c5c4a18d308b0cb5e7c99a2e6b8ac9b";
-    hash = "sha256-Wc73zfHWnmp1pF7PiRXYq3KbaQmojXufdmFv+d40Swc=";
+    rev = "3702598cf973c9573645b0ea732abad004427dc3";
+    hash = "sha256-3hxnNSu8a6H/yPWjNh7b2RUyTZmf+qCaDkLWoxlatgM=";
     fetchSubmodules = true;
   };
 
