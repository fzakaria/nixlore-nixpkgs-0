From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylibftdi: fix build
Date: Sun, 25 Oct 2026 22:41:53 +0000
Message-ID: <579005.patch.3369572c40a3@nixpkgs.nixlore.dev>
In-Reply-To: <579005@nixpkgs.nixlore.dev>
References: <579005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579005/commits/3369572c40a38458a4ed8050542877924f8ba1b3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylibftdi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylibftdi/default.nix b/pkgs/development/python-modules/pylibftdi/default.nix
index 2f07ed7b4e67..e2ad0e93337a 100644
--- a/pkgs/development/python-modules/pylibftdi/default.nix
+++ b/pkgs/development/python-modules/pylibftdi/default.nix
@@ -4,7 +4,7 @@
   fetchPypi,
   libftdi1,
   libusb1,
-  poetry-core,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     hash = "sha256-4iKbwQ0HfwGMvnsrSQInsrU4ZD+m97/xMs3hVUnKEps=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ setuptools ];
 
   dependencies = [
     libftdi1
