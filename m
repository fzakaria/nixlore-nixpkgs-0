From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uhi: 1.2.0 -> 1.2.1
Date: Wed, 14 Oct 2026 00:17:43 +0000
Message-ID: <573829.patch.817a74ac4a43@nixpkgs.nixlore.dev>
In-Reply-To: <573829@nixpkgs.nixlore.dev>
References: <573829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573829/commits/817a74ac4a43dda8650b243a8727caec5634a672
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uhi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uhi/default.nix b/pkgs/development/python-modules/uhi/default.nix
index e656b1fc617e..f058d0dd35b6 100644
--- a/pkgs/development/python-modules/uhi/default.nix
+++ b/pkgs/development/python-modules/uhi/default.nix
@@ -19,12 +19,12 @@
 
 buildPythonPackage rec {
   pname = "uhi";
-  version = "1.2.0";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-PCkr94hKfD815ofpLcdWQH5XXRnBXJ+ZyBl6FvtnCMI=";
+    hash = "sha256-/G7lskV69UTYmATvX1Uwyl/JSKUuMWjNXEU5sDp0Lc4=";
   };
 
   build-system = [
