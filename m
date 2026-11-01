From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.spmd-types: 0.2.5 -> 0.3.2
Date: Sun, 01 Nov 2026 17:30:24 +0000
Message-ID: <581849.patch.3bc4b04c2bf8@nixpkgs.nixlore.dev>
In-Reply-To: <581849@nixpkgs.nixlore.dev>
References: <581849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581849/commits/3bc4b04c2bf8ec20a8c2ace553e30bcdebbbb75b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spmd-types/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spmd-types/default.nix b/pkgs/development/python-modules/spmd-types/default.nix
index 898d16049996..22df350215d3 100644
--- a/pkgs/development/python-modules/spmd-types/default.nix
+++ b/pkgs/development/python-modules/spmd-types/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "spmd-types";
-  version = "0.2.5";
+  version = "0.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "meta-pytorch";
     repo = "spmd_types";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5N3EcZu9MsQM9Gzow+zt9GY89zd10Y8mpAgS/agGdpM=";
+    hash = "sha256-1A9WrU4ssx08hj2MJVgl9tD6gJmIbwck+unEADxIqXo=";
   };
 
   postPatch = ''
