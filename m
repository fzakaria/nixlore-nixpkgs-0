From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] python3.pkgs.pymorphy2-dicts-ru: no with lib; in meta
Date: Wed, 22 Oct 2025 08:56:55 +0000
Message-ID: <454488.patch.c3193e2a0b51@nixpkgs.nixlore.dev>
In-Reply-To: <454488@nixpkgs.nixlore.dev>
References: <454488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454488/commits/c3193e2a0b51d788dc177a4def42ed77d109dfac
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pymorphy2-dicts-ru/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymorphy2-dicts-ru/default.nix b/pkgs/development/python-modules/pymorphy2-dicts-ru/default.nix
index 2bab523c30c1..cbf27c7bdc32 100644
--- a/pkgs/development/python-modules/pymorphy2-dicts-ru/default.nix
+++ b/pkgs/development/python-modules/pymorphy2-dicts-ru/default.nix
@@ -16,10 +16,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pymorphy2_dicts_ru" ];
 
-  meta = with lib; {
+  meta = {
     description = "Russian dictionaries for pymorphy2";
     homepage = "https://github.com/kmike/pymorphy2-dicts/";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
