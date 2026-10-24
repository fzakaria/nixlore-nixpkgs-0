From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.awacs: 2.6.0 -> 2.6.1
Date: Sat, 24 Oct 2026 22:44:17 +0000
Message-ID: <578552.patch.08dfe815bc39@nixpkgs.nixlore.dev>
In-Reply-To: <578552@nixpkgs.nixlore.dev>
References: <578552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578552/commits/08dfe815bc39c91bd6b9be5d58723d223f0c5671
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/awacs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/awacs/default.nix b/pkgs/development/python-modules/awacs/default.nix
index e55560988d9e..7fb95436cfee 100644
--- a/pkgs/development/python-modules/awacs/default.nix
+++ b/pkgs/development/python-modules/awacs/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "awacs";
-  version = "2.6.0";
+  version = "2.6.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-eRmxXir9X08+YEVE+Bxa+OuasPokgcUoc1SJWGeRJ58=";
+    hash = "sha256-bM8PMgxHZs8eAjo5cpyxKL1E2ByM1Q7D/tC9QJovkFU=";
   };
 
   build-system = [
