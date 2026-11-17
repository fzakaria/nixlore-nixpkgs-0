From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] python3Packages.scramp: 1.4.5 -> 1.5.0
Date: Tue, 17 Nov 2026 09:43:01 +0000
Message-ID: <589427.patch.589ff6758a17@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/589ff6758a172e678e04ee012f318e9f97c9e364
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/tlocke/scramp/compare/1.4.5...1.5.0
---
 pkgs/development/python-modules/scramp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scramp/default.nix b/pkgs/development/python-modules/scramp/default.nix
index e80c90165a17..2fc927ab8633 100644
--- a/pkgs/development/python-modules/scramp/default.nix
+++ b/pkgs/development/python-modules/scramp/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "scramp";
-  version = "1.4.5";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "tlocke";
     repo = "scramp";
     rev = version;
-    hash = "sha256-KpododRJ+CYRGBR7Sr5cVBhJvUwh9YmPERd/DAJqEcY=";
+    hash = "sha256-S46M5nzBg4dhsb0xZVmeKIU5K9z5CtjmL9xa+vJ9fAw=";
   };
 
   build-system = [
