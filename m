From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ratarmount: 1.2.2 -> 1.2.3
Date: Mon, 20 Apr 2026 00:37:14 +0000
Message-ID: <511605.patch.9f96ca513653@nixpkgs.nixlore.dev>
In-Reply-To: <511605@nixpkgs.nixlore.dev>
References: <511605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511605/commits/9f96ca51365390722343f12fe6da78c0db09eedf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ratarmount/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ratarmount/default.nix b/pkgs/development/python-modules/ratarmount/default.nix
index 1f5ab7316c5a..a846969bd124 100644
--- a/pkgs/development/python-modules/ratarmount/default.nix
+++ b/pkgs/development/python-modules/ratarmount/default.nix
@@ -15,12 +15,12 @@
 
 buildPythonPackage rec {
   pname = "ratarmount";
-  version = "1.2.2";
+  version = "1.2.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-TwZ11KxFYqQTrk04GCk2igLI9bUYqFJU8f8I2vvnq38=";
+    hash = "sha256-TlKUMPONamTsE/6rCA/xmhcJ0TGlTDcLsu5fFFMdyA4=";
   };
 
   pythonRelaxDeps = [ "python-xz" ];
