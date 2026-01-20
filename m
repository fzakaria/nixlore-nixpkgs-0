From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newman: 6.2.1 -> 6.2.2
Date: Tue, 20 Jan 2026 00:09:07 +0000
Message-ID: <481805.patch.b709f443b653@nixpkgs.nixlore.dev>
In-Reply-To: <481805@nixpkgs.nixlore.dev>
References: <481805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481805/commits/b709f443b653f20be4246708cdebc1daababf429
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newman/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/newman/package.nix b/pkgs/by-name/ne/newman/package.nix
index 89b26c8ba8d9..c93a528afb75 100644
--- a/pkgs/by-name/ne/newman/package.nix
+++ b/pkgs/by-name/ne/newman/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "newman";
-  version = "6.2.1";
+  version = "6.2.2";
 
   src = fetchFromGitHub {
     owner = "postmanlabs";
     repo = "newman";
     tag = "v${version}";
-    hash = "sha256-p0/uHrLiqw5VnboXzLKF+f56ZfW77m5aoopf2zqIpQE=";
+    hash = "sha256-zp5x/eMF5MPpWrbqDt2t5p5LGx2g58hr+uySLRN3vR4=";
   };
 
-  npmDepsHash = "sha256-HQ5V0hisolXqWV/oWlroCzC7ZoNw0P9bwTxFyUrL3Hc=";
+  npmDepsHash = "sha256-Es4Pu3XG9qQiCpYJMIfhKiqCGb4R4Focu/2ol4qRiW8=";
 
   dontNpmBuild = true;
 
