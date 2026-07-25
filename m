From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pulumi-python: Mark tests to be re-enabled with v3.255.0
Date: Sat, 25 Jul 2026 13:32:41 +0000
Message-ID: <545609.patch.596714a34c75@nixpkgs.nixlore.dev>
In-Reply-To: <545609@nixpkgs.nixlore.dev>
References: <545609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545609/commits/596714a34c75a9ff0b393e84517b9ef6c00db099
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pulumi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pulumi/default.nix b/pkgs/development/python-modules/pulumi/default.nix
index 76185c5042d6..220dc44bbe2b 100644
--- a/pkgs/development/python-modules/pulumi/default.nix
+++ b/pkgs/development/python-modules/pulumi/default.nix
@@ -77,7 +77,7 @@ buildPythonPackage {
   ];
 
   disabledTestPaths = [
-    # Fail due to missing `pytest.mark.asyncio`, as of v3.253.0
+    # To be removed in v3.255.0; see https://github.com/pulumi/pulumi/issues/24048#issuecomment-5077378071
     "lib/test/test_deprecated.py::DeprecatedTests::test_non_deprecated_can_be_called"
     "lib/test/test_deprecated.py::DeprecatedTests::test_deprecated_can_be_called"
     "lib/test/test_deprecated.py::DeprecatedTests::test_deprecated_can_passthrough"
