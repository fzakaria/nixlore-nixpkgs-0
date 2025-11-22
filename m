From: "Trent Baldwin" <trent.baldwin@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scuba: 2.14.0 -> 2.14.1
Date: Sat, 22 Nov 2025 15:34:28 +0000
Message-ID: <464029.patch.a4616b0eab93@nixpkgs.nixlore.dev>
In-Reply-To: <464029@nixpkgs.nixlore.dev>
References: <464029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464029/commits/a4616b0eab9328647013e71e8d2e28e690371f08
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scuba/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scuba/package.nix b/pkgs/by-name/sc/scuba/package.nix
index af8b00cfcdda..ec87cc551181 100644
--- a/pkgs/by-name/sc/scuba/package.nix
+++ b/pkgs/by-name/sc/scuba/package.nix
@@ -6,13 +6,13 @@
 }:
 
 let
-  version = "2.14.0";
+  version = "2.14.1";
 
   src = fetchFromGitHub {
     owner = "JonathonReinhart";
     repo = "scuba";
     tag = "v${version}";
-    hash = "sha256-AX70js/bvt88zWJlXpuHIeBsBRfAL4qZjuthPFKSnFI=";
+    hash = "sha256-AbaBTI/gz5lifjMx00sxuUl1MxhYM93iKfGdpHsLjzk=";
   };
 
   # This must be built statically because scuba will execute unknown docker environments
@@ -61,6 +61,7 @@ python3Packages.buildPythonPackage rec {
     homepage = "https://github.com/JonathonReinhart/scuba";
     changelog = "https://github.com/JonathonReinhart/scuba/releases/tag/${src.tag}";
     license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ tbaldwin ];
     mainProgram = "scuba";
   };
