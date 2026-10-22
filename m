From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-didl-lite: 1.5.1 -> 1.5.2
Date: Thu, 22 Oct 2026 21:27:41 +0000
Message-ID: <577537.patch.4bd7844bdc3a@nixpkgs.nixlore.dev>
In-Reply-To: <577537@nixpkgs.nixlore.dev>
References: <577537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577537/commits/4bd7844bdc3ac0b56ddbc33e22ee619d0e3de7f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-didl-lite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-didl-lite/default.nix b/pkgs/development/python-modules/python-didl-lite/default.nix
index e46ba5675048..87d6657a0033 100644
--- a/pkgs/development/python-modules/python-didl-lite/default.nix
+++ b/pkgs/development/python-modules/python-didl-lite/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "python-didl-lite";
-  version = "1.5.1";
+  version = "1.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "StevenLooman";
     repo = "python-didl-lite";
     tag = version;
-    hash = "sha256-kzE3k1GXn+6dZTiywr4YYBrjmWY13ZQSRWL4N882+7U=";
+    hash = "sha256-S5ycOsPRyG2qsqRM+zNMPzCk+cNS9Eiep87kdAqO1sU=";
   };
 
   build-system = [ setuptools ];
