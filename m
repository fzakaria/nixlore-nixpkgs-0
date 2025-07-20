From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wayland-proxy-virtwl: 0-unstable-2025-01-07 -> 0-unstable-2025-06-22
Date: Sun, 20 Jul 2025 14:32:37 +0000
Message-ID: <426947.patch.0bd6e12e37a0@nixpkgs.nixlore.dev>
In-Reply-To: <426947@nixpkgs.nixlore.dev>
References: <426947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426947/commits/0bd6e12e37a095e97897f984fc79e5d2b99f43b0
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayland-proxy-virtwl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix b/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix
index dfa348e489c5..278641994b8d 100644
--- a/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix
+++ b/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix
@@ -9,13 +9,13 @@
 
 ocamlPackages.buildDunePackage {
   pname = "wayland-proxy-virtwl";
-  version = "0-unstable-2025-01-07";
+  version = "0-unstable-2025-06-22";
 
   src = fetchFromGitHub {
     owner = "talex5";
     repo = "wayland-proxy-virtwl";
-    rev = "a49bb541a7b008e13be226b3aaf0c4bda795af26";
-    sha256 = "sha256-lX/ccHV1E7iAuGqTig+fvcY22qyk4ZJui17nLotaWjw=";
+    rev = "513f8d791f405154bb4053fe29861c03dc1302f7";
+    sha256 = "sha256-OBeq1p5vIoVvGPyOB03qtNo4GstYwr4MkvlFcpvI4ZI=";
   };
 
   minimalOCamlVersion = "5.0";
