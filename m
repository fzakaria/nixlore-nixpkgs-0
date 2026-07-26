From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.http-message-signatures: add typing-extensions
Date: Sun, 26 Jul 2026 09:48:57 +0000
Message-ID: <545891.patch.1ad27597c315@nixpkgs.nixlore.dev>
In-Reply-To: <545891@nixpkgs.nixlore.dev>
References: <545891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545891/commits/1ad27597c315c76eb2783651b73431f4c2934107
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/http-message-signatures/default.nix          | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/http-message-signatures/default.nix b/pkgs/development/python-modules/http-message-signatures/default.nix
index 0a2dc0cc623c..679459c3a55b 100644
--- a/pkgs/development/python-modules/http-message-signatures/default.nix
+++ b/pkgs/development/python-modules/http-message-signatures/default.nix
@@ -7,6 +7,7 @@
   hatchling,
   pytestCheckHook,
   requests,
+  typing-extensions,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -31,6 +32,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     pytestCheckHook
     requests
+    typing-extensions
   ];
 
   enabledTestPaths = [ "test/test.py" ];
