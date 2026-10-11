From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newman: 6.2.2 -> 6.2.3
Date: Sun, 11 Oct 2026 01:23:58 +0000
Message-ID: <572652.patch.573a2f2b66e5@nixpkgs.nixlore.dev>
In-Reply-To: <572652@nixpkgs.nixlore.dev>
References: <572652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572652/commits/573a2f2b66e5257288fd76b1b411e16f224b7691
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newman/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/newman/package.nix b/pkgs/by-name/ne/newman/package.nix
index c93a528afb75..b0e812df21ff 100644
--- a/pkgs/by-name/ne/newman/package.nix
+++ b/pkgs/by-name/ne/newman/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "newman";
-  version = "6.2.2";
+  version = "6.2.3";
 
   src = fetchFromGitHub {
     owner = "postmanlabs";
     repo = "newman";
     tag = "v${version}";
-    hash = "sha256-zp5x/eMF5MPpWrbqDt2t5p5LGx2g58hr+uySLRN3vR4=";
+    hash = "sha256-NGeECEJTgWsBh1jGOS3kA+HGBB85Gt5oIIXOjWX8/yE=";
   };
 
-  npmDepsHash = "sha256-Es4Pu3XG9qQiCpYJMIfhKiqCGb4R4Focu/2ol4qRiW8=";
+  npmDepsHash = "sha256-uigNqVJNfv+EW35+rgZi9CPDFJjBCvKTKLEGVeJi4HA=";
 
   dontNpmBuild = true;
 
