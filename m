From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iseo-argo-ble: 0.9.6 -> 0.9.10
Date: Wed, 16 Sep 2026 17:28:46 +0000
Message-ID: <563973.patch.1cfa2c04d1d6@nixpkgs.nixlore.dev>
In-Reply-To: <563973@nixpkgs.nixlore.dev>
References: <563973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563973/commits/1cfa2c04d1d673ab1f9a389dd1da769e8361e50b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iseo-argo-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iseo-argo-ble/default.nix b/pkgs/development/python-modules/iseo-argo-ble/default.nix
index e562057a920c..12043c9c6fce 100644
--- a/pkgs/development/python-modules/iseo-argo-ble/default.nix
+++ b/pkgs/development/python-modules/iseo-argo-ble/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iseo-argo-ble";
-  version = "0.9.6";
+  version = "0.9.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "FezVrasta";
     repo = "iseo-argo-ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kIdAN8OhzSNW6jqN9ZNli0/RDZr7WNHNPulNYs9+o7U=";
+    hash = "sha256-beRrJStezm9TKv1zs0VBVd4vDvkxH70N+K+Gp1T8++k=";
   };
 
   build-system = [ hatchling ];
