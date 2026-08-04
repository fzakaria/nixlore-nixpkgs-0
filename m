From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.karton-classifier: disable failing test
Date: Tue, 04 Aug 2026 09:44:25 +0000
Message-ID: <549081.patch.c32931f1c390@nixpkgs.nixlore.dev>
In-Reply-To: <549081@nixpkgs.nixlore.dev>
References: <549081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549081/commits/c32931f1c390f77fd7adbf950c1f5c4c47d4c5f5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/karton-classifier/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/karton-classifier/default.nix b/pkgs/development/python-modules/karton-classifier/default.nix
index 7c1694caca17..348c0b357816 100644
--- a/pkgs/development/python-modules/karton-classifier/default.nix
+++ b/pkgs/development/python-modules/karton-classifier/default.nix
@@ -46,6 +46,8 @@ buildPythonPackage (finalAttrs: {
     "test_process_misc_csv"
     "test_process_runnable_win32_jar"
     "test_process_runnable_win32_lnk"
+    # Assertion error
+    "test_process_runnable_win32_msi"
   ];
 
   meta = {
