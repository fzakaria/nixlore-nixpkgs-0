From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] python3.pkgs.pymorphy3-dicts-uk: no with lib; in meta
Date: Wed, 22 Oct 2025 08:56:57 +0000
Message-ID: <454488.patch.897d2e7ef210@nixpkgs.nixlore.dev>
In-Reply-To: <454488@nixpkgs.nixlore.dev>
References: <454488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454488/commits/897d2e7ef210f39c675df22d62b90660f18d9fca
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymorphy3-dicts-uk/default.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pymorphy3-dicts-uk/default.nix b/pkgs/development/python-modules/pymorphy3-dicts-uk/default.nix
index 9a755f1559d7..3815a75ad139 100644
--- a/pkgs/development/python-modules/pymorphy3-dicts-uk/default.nix
+++ b/pkgs/development/python-modules/pymorphy3-dicts-uk/default.nix
@@ -19,10 +19,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pymorphy3_dicts_uk" ];
 
-  meta = with lib; {
+  meta = {
     description = "Ukrainian dictionaries for pymorphy3";
     homepage = "https://github.com/no-plagiarism/pymorphy3-dicts";
-    license = licenses.mit;
-    maintainers = with maintainers; [ jboy ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jboy ];
   };
 }
