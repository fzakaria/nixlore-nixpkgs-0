From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-cinderclient: 9.9.0 -> 9.10.0
Date: Sat, 12 Sep 2026 06:50:01 +0000
Message-ID: <562492.patch.691d6ef45276@nixpkgs.nixlore.dev>
In-Reply-To: <562492@nixpkgs.nixlore.dev>
References: <562492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562492/commits/691d6ef4527662290e7ee6fedcba2f7618fa7f18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-cinderclient/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-cinderclient/default.nix b/pkgs/development/python-modules/python-cinderclient/default.nix
index 6b3c99c167a8..12f52a4c55db 100644
--- a/pkgs/development/python-modules/python-cinderclient/default.nix
+++ b/pkgs/development/python-modules/python-cinderclient/default.nix
@@ -22,13 +22,13 @@
 
 buildPythonPackage rec {
   pname = "python-cinderclient";
-  version = "9.9.0";
+  version = "9.10.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "python_cinderclient";
     inherit version;
-    hash = "sha256-aX5NEsJJ85tB7PT6b8uMOMvy1rLYTW9RXtVnuC3NC9E=";
+    hash = "sha256-+4Vub0OCpMhNgvAEFePGZRS3PhLZRnmTUYK6T4ZRCRY=";
   };
 
   nativeBuildInputs = [
