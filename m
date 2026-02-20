From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] balanceofsatoshis: 19.4.14 -> 20.0.4
Date: Fri, 20 Feb 2026 18:58:53 +0000
Message-ID: <492554.patch.91833cf394a4@nixpkgs.nixlore.dev>
In-Reply-To: <492554@nixpkgs.nixlore.dev>
References: <492554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492554/commits/91833cf394a402af80db32f938307a3282605041
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balanceofsatoshis/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/balanceofsatoshis/package.nix b/pkgs/by-name/ba/balanceofsatoshis/package.nix
index bac4fa027759..c98bfb89d12f 100644
--- a/pkgs/by-name/ba/balanceofsatoshis/package.nix
+++ b/pkgs/by-name/ba/balanceofsatoshis/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage rec {
   pname = "balanceofsatoshis";
-  version = "19.4.14";
+  version = "20.0.4";
 
   src = fetchFromGitHub {
     owner = "alexbosworth";
     repo = "balanceofsatoshis";
     tag = "v${version}";
-    hash = "sha256-lXwE7/7ZWO6GD4SY0BPh/QXNpxkCYJS00Gjna0DkOE0=";
+    hash = "sha256-2nM+B/e/FSP2rTC2Yktw4mkw7McqL32xTnEYPh/gPAA=";
   };
 
-  npmDepsHash = "sha256-WKpbYzNd0srD8yVB7Xa4v4qF9qHBiHHtKrYitnqEPTM=";
+  npmDepsHash = "sha256-B77A+HPSDo5Y60TJk7N/8taGdWAZjf72Lvv7t3ziMbI=";
 
   nativeBuildInputs = [ python3 ];
 
