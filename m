From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vacuum-tube: 2.0.1 -> 2.1.1
Date: Thu, 26 Nov 2026 23:12:35 +0000
Message-ID: <593899.patch.96f6b0b4fe57@nixpkgs.nixlore.dev>
In-Reply-To: <593899@nixpkgs.nixlore.dev>
References: <593899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593899/commits/96f6b0b4fe574d2579e64067d8173d5eabbea3aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vacuum-tube/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vacuum-tube/package.nix b/pkgs/by-name/va/vacuum-tube/package.nix
index 222219e48f4a..7fede319ed6b 100644
--- a/pkgs/by-name/va/vacuum-tube/package.nix
+++ b/pkgs/by-name/va/vacuum-tube/package.nix
@@ -10,16 +10,16 @@
 
 buildNpmPackage rec {
   pname = "vacuum-tube";
-  version = "2.0.1";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "shy1132";
     repo = "VacuumTube";
     tag = "v${version}";
-    hash = "sha256-OgPdTTwJJwru9A9y8V930vRx5/+TdPDKALp0UXlGj7I=";
+    hash = "sha256-NOe8R8xEAx6MT2ziBANqtAHbowjws4phO1Zp7q7hBJc=";
   };
 
-  npmDepsHash = "sha256-8aUqQlaVydd4gJbo4HT4vjJYYXG2iTbV6h7yFzX+Gts=";
+  npmDepsHash = "sha256-2o51yBEbZ8KOQ7XTqipNk1d5MFuz096QYLVdmCbICFg=";
   makeCacheWritable = true;
 
   env = {
