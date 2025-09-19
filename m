From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pytest-spec: update changelog entry
Date: Fri, 19 Sep 2025 17:30:44 +0000
Message-ID: <444402.patch.2025202a2955@nixpkgs.nixlore.dev>
In-Reply-To: <444402@nixpkgs.nixlore.dev>
References: <444402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444402/commits/2025202a29554586ff9e34af1e815c3d20551a5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-spec/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-spec/default.nix b/pkgs/development/python-modules/pytest-spec/default.nix
index 5a1beed00f82..c06c621ce12f 100644
--- a/pkgs/development/python-modules/pytest-spec/default.nix
+++ b/pkgs/development/python-modules/pytest-spec/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pytest_spec" ];
 
   meta = {
-    changelog = "https://github.com/pchomik/pytest-spec/blob/${src.rev}/CHANGES.txt";
+    changelog = "https://github.com/pchomik/pytest-spec/blob/${src.tag}/CHANGES.txt";
     description = "Pytest plugin to display test execution output like a SPECIFICATION";
     homepage = "https://github.com/pchomik/pytest-spec";
     license = lib.licenses.gpl2Plus;
