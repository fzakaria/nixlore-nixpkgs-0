From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.pandas-stubs: 2.2.3.250308 -> 2.3.0.250703-unstable-2025-08-25
Date: Tue, 26 Aug 2025 01:50:51 +0000
Message-ID: <436974.patch.b5c617892969@nixpkgs.nixlore.dev>
In-Reply-To: <436974@nixpkgs.nixlore.dev>
References: <436974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436974/commits/b5c61789296975ed4f87855467cd422a663cd2c7
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pandas-stubs/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pandas-stubs/default.nix b/pkgs/development/python-modules/pandas-stubs/default.nix
index cc22e73d99d6..db187655a113 100644
--- a/pkgs/development/python-modules/pandas-stubs/default.nix
+++ b/pkgs/development/python-modules/pandas-stubs/default.nix
@@ -34,9 +34,9 @@
   xlsxwriter,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "pandas-stubs";
-  version = "2.2.3.250308";
+  version = "2.3.0.250703-unstable-2025-08-25";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -44,8 +44,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pandas-dev";
     repo = "pandas-stubs";
-    tag = "v${version}";
-    hash = "sha256-93XVzdb3A2S+Exk33v3U8HDMg9vPKAEkWjLZnBaXMWQ=";
+    rev = "3033eea474b754f7deabfa25a3377ed1efb85c15";
+    hash = "sha256-1RU18pP3rmKoemwk44B3RG0D5jiNkx2fxxcXwMBEngY=";
   };
 
   build-system = [ poetry-core ];
