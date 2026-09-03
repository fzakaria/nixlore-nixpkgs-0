From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbird-dashboard: 2.94.0 -> 2.98.0
Date: Thu, 03 Sep 2026 23:21:14 +0000
Message-ID: <559696.patch.ba1f7b8722d7@nixpkgs.nixlore.dev>
In-Reply-To: <559696@nixpkgs.nixlore.dev>
References: <559696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559696/commits/ba1f7b8722d7fa1c3196aa044c66b288448040c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbird-dashboard/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netbird-dashboard/package.nix b/pkgs/by-name/ne/netbird-dashboard/package.nix
index 9b794b967296..f1c026422709 100644
--- a/pkgs/by-name/ne/netbird-dashboard/package.nix
+++ b/pkgs/by-name/ne/netbird-dashboard/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "netbird-dashboard";
-  version = "2.94.0";
+  version = "2.98.0";
 
   src = fetchFromGitHub {
     owner = "netbirdio";
     repo = "dashboard";
     rev = "v${version}";
-    hash = "sha256-kcGGqCFZtGog4BaKLHTTxz+90JlqUx5zt0TolwInaAo=";
+    hash = "sha256-wyYZ3wpBM4tLb/e49SfHmwz6dRCPdAjvJy4ZDgPRdwI=";
   };
 
-  npmDepsHash = "sha256-oP01EmLkPK8EuAEc/Bh181uRoycmO2yvhCEII+FQdWM=";
+  npmDepsHash = "sha256-PiRXoYa/TQ/jTSw9E6V8HYM6t2Hl20fuPu6zx6s9WpM=";
   npmFlags = [ "--legacy-peer-deps" ];
 
   installPhase = ''
