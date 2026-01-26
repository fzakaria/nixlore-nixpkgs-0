From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opencc: 1.2.0 -> 1.4.1
Date: Mon, 26 Jan 2026 10:34:28 +0000
Message-ID: <483939.patch.a2547dba7f63@nixpkgs.nixlore.dev>
In-Reply-To: <483939@nixpkgs.nixlore.dev>
References: <483939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483939/commits/a2547dba7f63fde190e0cf142bc0355e8cf3e7b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opencc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opencc/default.nix b/pkgs/development/python-modules/opencc/default.nix
index 83e1f7eb129a..e20b6f7300e5 100644
--- a/pkgs/development/python-modules/opencc/default.nix
+++ b/pkgs/development/python-modules/opencc/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "opencc";
-  version = "1.2.0";
+  version = "1.4.1";
   format = "setuptools";
 
   src = fetchPypi {
     pname = "opencc";
     inherit version;
-    hash = "sha256-K7kTx+04hGaybTivTIxLtBndtQMjXQcPDuGySZjvi8o=";
+    hash = "sha256-osWCFWJqxRMcXbJ3dmZ41VL8KW6eApnvGDy2fBp/MOc=";
   };
 
   nativeBuildInputs = [
