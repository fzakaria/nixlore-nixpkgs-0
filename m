From: "pinn3" <iam@lacking.education>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surge-cli: 0.23.1 -> 0.58.0
Date: Wed, 18 Nov 2026 20:05:55 +0000
Message-ID: <590054.patch.8d13ce65c407@nixpkgs.nixlore.dev>
In-Reply-To: <590054@nixpkgs.nixlore.dev>
References: <590054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590054/commits/8d13ce65c40794968b85d8e29c6fff4aa1022817
X-GitHub-Login: pinn3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surge-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/surge-cli/package.nix b/pkgs/by-name/su/surge-cli/package.nix
index dec1b1f29089..f90cd4e5194f 100644
--- a/pkgs/by-name/su/surge-cli/package.nix
+++ b/pkgs/by-name/su/surge-cli/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "surge-cli";
-  version = "0.23.1";
+  version = "0.58.0";
 
   src = fetchFromGitHub {
     owner = "sintaxi";
     repo = "surge";
     rev = "v${version}";
-    hash = "sha256-EpYww/YCQhPFmnOJ1zbigI2qyUrKN2TxKHEju/0Si3M=";
+    hash = "sha256-6R4W+8qqelGrGp/wJp+KkSo2HYQXu0OBQjpgjOXPLe4=";
   };
 
-  npmDepsHash = "sha256-F1C/sfOT/Tf+h28g1umP6czLFIsxDkbvT14ZfWLTiCE=";
+  npmDepsHash = "sha256-m2+Ny6qBVoyMs7ys+MD9vs7VHpL/B+j+5gDM8hixsbg=";
 
   dontNpmBuild = true;
 
