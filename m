From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.imap-tools: re-enable previously failing tests
Date: Wed, 14 Oct 2026 19:53:16 +0000
Message-ID: <574122.patch.44c384a4d413@nixpkgs.nixlore.dev>
In-Reply-To: <574122@nixpkgs.nixlore.dev>
References: <574122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574122/commits/44c384a4d413fac2c8e4d96e1ec9893e8ec3c277
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imap-tools/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/imap-tools/default.nix b/pkgs/development/python-modules/imap-tools/default.nix
index 18b9d80a6909..358d9df7d3a1 100644
--- a/pkgs/development/python-modules/imap-tools/default.nix
+++ b/pkgs/development/python-modules/imap-tools/default.nix
@@ -30,10 +30,6 @@ buildPythonPackage (finalAttrs: {
     "test_folders"
     "test_idle"
     "test_live"
-    # broken on Python 3.14.7
-    # reported upstream: https://github.com/ikvk/imap_tools/issues/271
-    "test_login_quotes_plain_username"
-    "test_login_quotes_username_with_special_chars"
   ];
 
   pythonImportsCheck = [ "imap_tools" ];
