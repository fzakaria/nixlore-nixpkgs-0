From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.duo-client: 5.5.0 -> 5.7.0
Date: Fri, 27 Feb 2026 10:06:49 +0000
Message-ID: <494671.patch.432eb9e4fdb4@nixpkgs.nixlore.dev>
In-Reply-To: <494671@nixpkgs.nixlore.dev>
References: <494671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494671/commits/432eb9e4fdb4d9ee067aa52eb9af3f34ce09d733
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/duo-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/duo-client/default.nix b/pkgs/development/python-modules/duo-client/default.nix
index be097f45b59d..8f8179fb76c3 100644
--- a/pkgs/development/python-modules/duo-client/default.nix
+++ b/pkgs/development/python-modules/duo-client/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "duo-client";
-  version = "5.5.0";
+  version = "5.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "duosecurity";
     repo = "duo_client_python";
     tag = version;
-    hash = "sha256-5ZPs2099G9oBbDpComNDP3c4B0NjWirBMZY4orO9YfA=";
+    hash = "sha256-TJ2ofRmAN6H3uvDSwpxSpll1IEwba8bYsx5nzaVlAlU=";
   };
 
   postPatch = ''
