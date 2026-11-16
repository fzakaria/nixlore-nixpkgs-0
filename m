From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.openpyxl: update homepage
Date: Mon, 16 Nov 2026 01:25:17 +0000
Message-ID: <588837.patch.53eda98f50c8@nixpkgs.nixlore.dev>
In-Reply-To: <588837@nixpkgs.nixlore.dev>
References: <588837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588837/commits/53eda98f50c8fde600049b790364704475a347cc
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/development/python-modules/openpyxl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/openpyxl/default.nix b/pkgs/development/python-modules/openpyxl/default.nix
index 72f88a169d81..f81b9ea8d2a3 100644
--- a/pkgs/development/python-modules/openpyxl/default.nix
+++ b/pkgs/development/python-modules/openpyxl/default.nix
@@ -47,7 +47,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python library to read/write Excel 2010 xlsx/xlsm files";
-    homepage = "https://openpyxl.readthedocs.org";
+    homepage = "https://openpyxl.pages.heptapod.net/openpyxl/";
     changelog = "https://foss.heptapod.net/openpyxl/openpyxl/-/blob/${version}/doc/changes.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ lihop ];
