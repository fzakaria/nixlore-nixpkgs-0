From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clpeak: 3.0.4 -> 3.0.5
Date: Sat, 07 Nov 2026 18:37:36 +0000
Message-ID: <584634.patch.57f7188188a9@nixpkgs.nixlore.dev>
In-Reply-To: <584634@nixpkgs.nixlore.dev>
References: <584634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584634/commits/57f7188188a90eee78a59eb41101ba2358b028e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clpeak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clpeak/package.nix b/pkgs/by-name/cl/clpeak/package.nix
index 4dd02cbc35c0..4e26e5eecce1 100644
--- a/pkgs/by-name/cl/clpeak/package.nix
+++ b/pkgs/by-name/cl/clpeak/package.nix
@@ -9,14 +9,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clpeak";
-  version = "3.0.4";
+  version = "3.0.5";
 
   src = fetchFromGitHub {
     owner = "krrishnarraj";
     repo = "clpeak";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-gBGpf4MBhIPeDnVOAOgwQic9MYVQTN40Pdo4bdLbZQQ=";
+    hash = "sha256-Z5DbjNVsAJpYTcRDdCWFrDmIrowbQYSURr2nGKZ/NNs=";
   };
 
   nativeBuildInputs = [ cmake ];
