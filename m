From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kneed: 0.8.5 -> 0.8.6
Date: Wed, 25 Mar 2026 20:20:14 +0000
Message-ID: <503496.patch.cee08f73bf3f@nixpkgs.nixlore.dev>
In-Reply-To: <503496@nixpkgs.nixlore.dev>
References: <503496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503496/commits/cee08f73bf3fc940ecdfec0501bf86394e09d1e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kneed/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kneed/default.nix b/pkgs/development/python-modules/kneed/default.nix
index a065a089b175..cdfe3fe15bf2 100644
--- a/pkgs/development/python-modules/kneed/default.nix
+++ b/pkgs/development/python-modules/kneed/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "kneed";
-  version = "0.8.5";
+  version = "0.8.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "arvkevi";
     repo = "kneed";
     tag = "v${version}";
-    sha256 = "sha256-oakP6NkdvTzMZcoXS6cKNsRo//K+CoPLlhvbQLGij00=";
+    sha256 = "sha256-A9d5igX9Eqr3rgx93VMee9yFEs6WfO0bb/eCEFCxUJg=";
   };
 
   build-system = [ hatchling ];
