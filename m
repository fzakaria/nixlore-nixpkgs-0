From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.edk2-pytool-library: 0.23.17 -> 0.23.18
Date: Tue, 17 Nov 2026 08:14:32 +0000
Message-ID: <589384.patch.1a280755372a@nixpkgs.nixlore.dev>
In-Reply-To: <589384@nixpkgs.nixlore.dev>
References: <589384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589384/commits/1a280755372a770e8b57e8e4ab6c910ed55d2704
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/edk2-pytool-library/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/edk2-pytool-library/default.nix b/pkgs/development/python-modules/edk2-pytool-library/default.nix
index 5ca0550ed8fb..2e69d276eb43 100644
--- a/pkgs/development/python-modules/edk2-pytool-library/default.nix
+++ b/pkgs/development/python-modules/edk2-pytool-library/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "edk2-pytool-library";
-  version = "0.23.17";
+  version = "0.23.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tianocore";
     repo = "edk2-pytool-library";
     tag = "v${version}";
-    hash = "sha256-VQJ549UE0zhrSh6Xu/QjwHcK/xdT6wYDJ3o+5XH3DU8=";
+    hash = "sha256-Ca/hLUY0zSKS2fqLX/F3bkTx2OBXnJmrvL017ofym9U=";
   };
 
   build-system = [
