From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.authlib: add missing input joserfc
Date: Mon, 27 Apr 2026 14:03:47 +0000
Message-ID: <514038.patch.1d443ab9b556@nixpkgs.nixlore.dev>
In-Reply-To: <514038@nixpkgs.nixlore.dev>
References: <514038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514038/commits/1d443ab9b55617b6f3b1269167a79f873a590686
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/authlib/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/authlib/default.nix b/pkgs/development/python-modules/authlib/default.nix
index 8ecefc343f46..6e9b14911a96 100644
--- a/pkgs/development/python-modules/authlib/default.nix
+++ b/pkgs/development/python-modules/authlib/default.nix
@@ -4,9 +4,10 @@
   cachelib,
   cryptography,
   fetchFromGitHub,
-  flask,
   flask-sqlalchemy,
+  flask,
   httpx,
+  joserfc,
   mock,
   pytest-asyncio,
   pytestCheckHook,
@@ -33,6 +34,7 @@ buildPythonPackage rec {
 
   dependencies = [
     cryptography
+    joserfc
   ];
 
   nativeCheckInputs = [
