From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prefect: 3.9.3 -> 3.9.4
Date: Fri, 20 Nov 2026 08:22:16 +0000
Message-ID: <590765.patch.cea04713443b@nixpkgs.nixlore.dev>
In-Reply-To: <590765@nixpkgs.nixlore.dev>
References: <590765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590765/commits/cea04713443bb529ffaac6e2d0a0c19003267447
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prefect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
index 4571dc92c740..0d57038db90a 100644
--- a/pkgs/development/python-modules/prefect/default.nix
+++ b/pkgs/development/python-modules/prefect/default.nix
@@ -92,14 +92,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "prefect";
-  version = "3.9.3";
+  version = "3.9.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PrefectHQ";
     repo = "prefect";
     tag = finalAttrs.version;
-    hash = "sha256-/icztI8ZIIlyYcaVTUuA+isqT1pL+bBoCZXj6eWVdEk=";
+    hash = "sha256-t2VKhvFKlgAd/R6MNTtaNXRSv43mg5RGXIS2g5KNgwI=";
   };
 
   postPatch = ''
