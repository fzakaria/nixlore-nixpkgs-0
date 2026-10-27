From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ansitable: 0.11.7 -> 1.2.0
Date: Tue, 27 Oct 2026 12:08:01 +0000
Message-ID: <579635.patch.e8418f3c94ce@nixpkgs.nixlore.dev>
In-Reply-To: <579635@nixpkgs.nixlore.dev>
References: <579635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579635/commits/e8418f3c94cee8788d6ed7469f718fa0660d8f07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansitable/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansitable/default.nix b/pkgs/development/python-modules/ansitable/default.nix
index e12419ea0bf6..be2f235f6089 100644
--- a/pkgs/development/python-modules/ansitable/default.nix
+++ b/pkgs/development/python-modules/ansitable/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage rec {
   pname = "ansitable";
-  version = "0.11.7";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-A7seYrOgTvO9npvE0vRbKlkiGqi1P6Q/mKXfWKQz4aE=";
+    hash = "sha256-baf/GemGygLLZK3f2Nv7qLYQVP/44O/kWLeP0KLZyhs=";
   };
 
   build-system = [ hatchling ];
