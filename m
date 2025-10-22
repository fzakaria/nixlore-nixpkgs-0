From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] python3.pkgs.pymorphy3-dicts-ru: no with lib; in meta
Date: Wed, 22 Oct 2025 08:56:56 +0000
Message-ID: <454488.patch.48f627f1c887@nixpkgs.nixlore.dev>
In-Reply-To: <454488@nixpkgs.nixlore.dev>
References: <454488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454488/commits/48f627f1c887d256f8145f0538ab00ee96f3ddc0
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymorphy3-dicts-ru/default.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pymorphy3-dicts-ru/default.nix b/pkgs/development/python-modules/pymorphy3-dicts-ru/default.nix
index 83a91b0f6aae..39a85139f39e 100644
--- a/pkgs/development/python-modules/pymorphy3-dicts-ru/default.nix
+++ b/pkgs/development/python-modules/pymorphy3-dicts-ru/default.nix
@@ -19,10 +19,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pymorphy3_dicts_ru" ];
 
-  meta = with lib; {
+  meta = {
     description = "Russian dictionaries for pymorphy3";
     homepage = "https://github.com/no-plagiarism/pymorphy3-dicts";
-    license = licenses.mit;
-    maintainers = with maintainers; [ jboy ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jboy ];
   };
 }
