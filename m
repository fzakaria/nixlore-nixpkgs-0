From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.elmax-api: 0.0.6.4rc0 -> 0.0.6.3
Date: Thu, 11 Sep 2025 18:38:30 +0000
Message-ID: <442131.patch.fd64e777b61e@nixpkgs.nixlore.dev>
In-Reply-To: <442131@nixpkgs.nixlore.dev>
References: <442131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442131/commits/fd64e777b61e3d63bc49df2449e494b0e44c1c06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/elmax-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/elmax-api/default.nix b/pkgs/development/python-modules/elmax-api/default.nix
index 3f9969637ecc..c476dced3f80 100644
--- a/pkgs/development/python-modules/elmax-api/default.nix
+++ b/pkgs/development/python-modules/elmax-api/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "elmax-api";
-  version = "0.0.6.4rc0";
+  version = "0.0.6.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "albertogeniola";
     repo = "elmax-api";
     tag = "v${version}";
-    hash = "sha256-BYVfP8B+p4J4gW+64xh9bT9sDcu/lk0R+MvLsYLwRfQ=";
+    hash = "sha256-jnm1AFnPxZIgD815ZFxV/i9ar4cZfsYJ0+xDpM3hKmg=";
   };
 
   build-system = [ setuptools ];
