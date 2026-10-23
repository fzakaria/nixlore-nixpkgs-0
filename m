From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.airos: 0.6.12 -> 0.6.13
Date: Fri, 23 Oct 2026 03:32:25 +0000
Message-ID: <577643.patch.80233c8203be@nixpkgs.nixlore.dev>
In-Reply-To: <577643@nixpkgs.nixlore.dev>
References: <577643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577643/commits/80233c8203bee8fb18e7fd68641340a76fc3492a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/airos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/airos/default.nix b/pkgs/development/python-modules/airos/default.nix
index 9e34eb812171..3983c8a80d06 100644
--- a/pkgs/development/python-modules/airos/default.nix
+++ b/pkgs/development/python-modules/airos/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "airos";
-  version = "0.6.12";
+  version = "0.6.13";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
     owner = "CoMPaTech";
     repo = "python-airos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6bm23ZzZD9PYSE3ntW5eJc1WvjlktfJ8CzQrwthg3b4=";
+    hash = "sha256-GiAtW6wQvOuDT0+ZMeMcpnZDey7bkFzbh1Eo0b5Pth4=";
   };
 
   build-system = [ setuptools_80 ];
