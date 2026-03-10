From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-cinderclient: 9.8.0 -> 9.9.0
Date: Tue, 10 Mar 2026 04:16:05 +0000
Message-ID: <498446.patch.385b5320663d@nixpkgs.nixlore.dev>
In-Reply-To: <498446@nixpkgs.nixlore.dev>
References: <498446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498446/commits/385b5320663d278856af2dd1a6928fe1ae215c41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-cinderclient/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-cinderclient/default.nix b/pkgs/development/python-modules/python-cinderclient/default.nix
index 9b62a1a3f250..7f7ea4edc134 100644
--- a/pkgs/development/python-modules/python-cinderclient/default.nix
+++ b/pkgs/development/python-modules/python-cinderclient/default.nix
@@ -22,13 +22,13 @@
 
 buildPythonPackage rec {
   pname = "python-cinderclient";
-  version = "9.8.0";
+  version = "9.9.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "python_cinderclient";
     inherit version;
-    hash = "sha256-vT7p+Uh8XnmVfwGKaz8t7OcFna2PYVXYPdS265RHoR0=";
+    hash = "sha256-aX5NEsJJ85tB7PT6b8uMOMvy1rLYTW9RXtVnuC3NC9E=";
   };
 
   nativeBuildInputs = [
