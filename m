From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ares-cli: unpin nodejs version
Date: Sat, 05 Dec 2026 16:34:07 +0000
Message-ID: <598006.patch.24f8db14be02@nixpkgs.nixlore.dev>
In-Reply-To: <598006@nixpkgs.nixlore.dev>
References: <598006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598006/commits/24f8db14be02a69a856fdc59597712343a111463
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ares-cli/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ar/ares-cli/package.nix b/pkgs/by-name/ar/ares-cli/package.nix
index 3ec4664b2428..a3d0e6d18e83 100644
--- a/pkgs/by-name/ar/ares-cli/package.nix
+++ b/pkgs/by-name/ar/ares-cli/package.nix
@@ -3,7 +3,6 @@
   buildNpmPackage,
   fetchFromGitHub,
   nix-update-script,
-  nodejs_22,
 }:
 
 buildNpmPackage rec {
@@ -16,8 +15,6 @@ buildNpmPackage rec {
     hash = "sha256-ziOZb+kzsAge6OxB/Vsaj04duZfeuezZFet2HdXPA58=";
   };
 
-  nodejs = nodejs_22;
-
   dontNpmBuild = true;
   npmDepsHash = "sha256-k8PRP1liSbJze2SHkmvUBqcGuAusnudwgj6ANMu32A8=";
 
