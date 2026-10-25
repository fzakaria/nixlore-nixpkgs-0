From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.domdf-python-tools: 3.10.0 -> 3.11.0
Date: Sun, 25 Oct 2026 17:06:45 +0000
Message-ID: <578900.patch.e0b1a140993f@nixpkgs.nixlore.dev>
In-Reply-To: <578900@nixpkgs.nixlore.dev>
References: <578900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578900/commits/e0b1a140993fbb96000d6729962689bf6a650824
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/domdf-python-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/domdf-python-tools/default.nix b/pkgs/development/python-modules/domdf-python-tools/default.nix
index 379447e35781..0880fe37e53b 100644
--- a/pkgs/development/python-modules/domdf-python-tools/default.nix
+++ b/pkgs/development/python-modules/domdf-python-tools/default.nix
@@ -8,13 +8,13 @@
 }:
 buildPythonPackage rec {
   pname = "domdf-python-tools";
-  version = "3.10.0";
+  version = "3.11.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "domdf_python_tools";
-    hash = "sha256-KuMI0vTx6RRfX0ulf4QPv9HCmD7ibkgkNHeJZJ064pg=";
+    hash = "sha256-UYrEeyenmacrATd/IViOQVUKWZGMJadPtV/H0V+7JDQ=";
   };
 
   build-system = [ hatch-requirements-txt ];
