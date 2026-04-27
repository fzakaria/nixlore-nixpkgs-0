From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ftputil: 5.1.0 -> 5.2.0
Date: Mon, 27 Apr 2026 18:46:36 +0000
Message-ID: <514133.patch.124ec6f2af5f@nixpkgs.nixlore.dev>
In-Reply-To: <514133@nixpkgs.nixlore.dev>
References: <514133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514133/commits/124ec6f2af5ff98541509b084877bd69fb8dabe0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ftputil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ftputil/default.nix b/pkgs/development/python-modules/ftputil/default.nix
index 32b4b6b60039..0492acc3384a 100644
--- a/pkgs/development/python-modules/ftputil/default.nix
+++ b/pkgs/development/python-modules/ftputil/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "ftputil";
-  version = "5.1.0";
+  version = "5.2.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-6eYtP9MH75xS5Dsz/ZJ1n8lMBNi1F4+F9kGxg5BtQ1M=";
+    hash = "sha256-2IK6UcUDXPio+zMkCDYHVgbXYp5FasS9DoDA2jge720=";
   };
 
   nativeCheckInputs = [
