From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-octaviaclient: 3.13.0 -> 3.15.0
Date: Fri, 15 May 2026 12:09:15 +0000
Message-ID: <520416.patch.0051d864380c@nixpkgs.nixlore.dev>
In-Reply-To: <520416@nixpkgs.nixlore.dev>
References: <520416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520416/commits/0051d864380cb7b956a58acf59d0cd553b02d842
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-octaviaclient/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-octaviaclient/default.nix b/pkgs/development/python-modules/python-octaviaclient/default.nix
index dd7574d829f8..0ee68d148126 100644
--- a/pkgs/development/python-modules/python-octaviaclient/default.nix
+++ b/pkgs/development/python-modules/python-octaviaclient/default.nix
@@ -18,13 +18,13 @@
 
 buildPythonPackage rec {
   pname = "python-octaviaclient";
-  version = "3.13.0";
+  version = "3.15.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "python_octaviaclient";
     inherit version;
-    hash = "sha256-Iq1TdXMUDqrE33V+yh8H7yYPIW01NVEa6cPqFPq4Yv4=";
+    hash = "sha256-sJkCRjQ4b6JDtFVP1ex5lssC3zN8bcQTpKP/hHWuqjs=";
   };
 
   # NOTE(vinetos): This explicit dependency is removed to avoid infinite recursion
