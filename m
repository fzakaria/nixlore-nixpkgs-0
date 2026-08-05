From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textual-textarea: cleanup disabled tests
Date: Wed, 05 Aug 2026 08:42:47 +0000
Message-ID: <549451.patch.5ee318cfd435@nixpkgs.nixlore.dev>
In-Reply-To: <549451@nixpkgs.nixlore.dev>
References: <549451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549451/commits/5ee318cfd435e15c2a7527b45a4ded4c8fe4c835
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/textual-textarea/default.nix            | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/textual-textarea/default.nix b/pkgs/development/python-modules/textual-textarea/default.nix
index 1b8ddf277862..e6dfd203e89b 100644
--- a/pkgs/development/python-modules/textual-textarea/default.nix
+++ b/pkgs/development/python-modules/textual-textarea/default.nix
@@ -47,13 +47,6 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # AssertionError: assert None == 'word'
-    # https://github.com/tconbeer/textual-textarea/issues/312
-    "test_autocomplete"
-    "test_autocomplete_with_types"
-  ];
-
   pythonImportsCheck = [ "textual_textarea" ];
 
   meta = {
