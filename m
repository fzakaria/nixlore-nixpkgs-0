From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.casa-formats-io: migrate to pyproject
Date: Tue, 02 Jun 2026 23:19:40 +0000
Message-ID: <527334.patch.ece55c64eb48@nixpkgs.nixlore.dev>
In-Reply-To: <527334@nixpkgs.nixlore.dev>
References: <527334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527334/commits/ece55c64eb48ccc5f5c0b158be1aff5a899ee4b5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/casa-formats-io/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/casa-formats-io/default.nix b/pkgs/development/python-modules/casa-formats-io/default.nix
index 35a52cf569ca..e440a39262da 100644
--- a/pkgs/development/python-modules/casa-formats-io/default.nix
+++ b/pkgs/development/python-modules/casa-formats-io/default.nix
@@ -12,8 +12,7 @@
 buildPythonPackage rec {
   pname = "casa-formats-io";
   version = "0.3.0";
-  format = "setuptools";
-  prproject = true;
+  pyproject = true;
 
   src = fetchPypi {
     pname = "casa_formats_io";
