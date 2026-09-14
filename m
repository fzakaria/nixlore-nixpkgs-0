From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.total-connect-client: 2026.7 -> 2026.9
Date: Mon, 14 Sep 2026 17:40:08 +0000
Message-ID: <563279.patch.4d631fafbdd3@nixpkgs.nixlore.dev>
In-Reply-To: <563279@nixpkgs.nixlore.dev>
References: <563279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563279/commits/4d631fafbdd374cb1151f8d1b9706b0c2214ab94
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/total-connect-client/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/total-connect-client/default.nix b/pkgs/development/python-modules/total-connect-client/default.nix
index f188f8725828..a5157f478ac5 100644
--- a/pkgs/development/python-modules/total-connect-client/default.nix
+++ b/pkgs/development/python-modules/total-connect-client/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "total-connect-client";
-  version = "2026.7";
+  version = "2026.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "craigjmidwinter";
     repo = "total-connect-client";
     tag = version;
-    hash = "sha256-kFVjlDgWeepUcMg+GQq5BlBGOXhOPOnRUT8CArlTFV0=";
+    hash = "sha256-MUJEpkbgsAVND13wL0/kOGZ+HfsWby4qSRNIIDCCFN8=";
   };
 
   build-system = [ setuptools ];
