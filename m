From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rstr: 3.2.2 -> 4.0.0
Date: Thu, 26 Nov 2026 04:32:04 +0000
Message-ID: <593432.patch.b4640162b3e1@nixpkgs.nixlore.dev>
In-Reply-To: <593432@nixpkgs.nixlore.dev>
References: <593432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593432/commits/b4640162b3e1cbd5c8a1ee1be629bb9cb78e15cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rstr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rstr/default.nix b/pkgs/development/python-modules/rstr/default.nix
index 29720b5dbf3f..8ad3ac449ff3 100644
--- a/pkgs/development/python-modules/rstr/default.nix
+++ b/pkgs/development/python-modules/rstr/default.nix
@@ -9,11 +9,11 @@
 
 buildPythonPackage rec {
   pname = "rstr";
-  version = "3.2.2";
+  version = "4.0.0";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-xKVk1N+0Ry2THRRcQ9HPGteMJFkhQud1W4hmF57qwBI=";
+    hash = "sha256-Gh5/MEsCke28EpVanLQJO/4cfB1I4Hl+dSuzvyokV0o=";
   };
 
   pyproject = true;
