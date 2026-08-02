From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] python3Packages.otcextensions: 0.34.3 -> 0.34.4
Date: Sun, 02 Aug 2026 22:05:04 +0000
Message-ID: <548595.patch.e73df5d09738@nixpkgs.nixlore.dev>
In-Reply-To: <548595@nixpkgs.nixlore.dev>
References: <548595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548595/commits/e73df5d097385ac87bb4f4c4da4a785e47b4a4c4
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/otcextensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/otcextensions/default.nix b/pkgs/development/python-modules/otcextensions/default.nix
index 74ed23b84ea3..10e0aff66a21 100644
--- a/pkgs/development/python-modules/otcextensions/default.nix
+++ b/pkgs/development/python-modules/otcextensions/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "otcextensions";
-  version = "0.34.3";
+  version = "0.34.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "opentelekomcloud";
     repo = "python-otcextensions";
     tag = version;
-    hash = "sha256-Kk1WmyquSZ7H52YNYEMM8woq3mYDuZ/2Ut+w0hESOzw=";
+    hash = "sha256-dXnXKg6EYgSydzTGi+ogibCqNAN94Hib0Czt1wbZJ8o=";
   };
 
   env.PBR_VERSION = version;
