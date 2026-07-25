From: =?utf-8?q?Ga=C3=ABl_James?= <gael.james@aisin-europe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textual-slider: 91e64baf -> 0.2.0
Date: Sat, 25 Jul 2026 23:43:50 +0000
Message-ID: <545790.patch.ba38f3abdc66@nixpkgs.nixlore.dev>
In-Reply-To: <545790@nixpkgs.nixlore.dev>
References: <545790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545790/commits/ba38f3abdc669a1a4709d6f6c194c9dfaaf065ea
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/textual-slider/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/textual-slider/default.nix b/pkgs/development/python-modules/textual-slider/default.nix
index f5c09b0f730a..aa260f4669b1 100644
--- a/pkgs/development/python-modules/textual-slider/default.nix
+++ b/pkgs/development/python-modules/textual-slider/default.nix
@@ -6,15 +6,15 @@
   textual,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "textual-slider";
   version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "TomJGooding";
     repo = "textual-slider";
-    rev = "91e64bafe3aa72f8d875e76b437d6af9320e039e";
-    hash = "sha256-lwN7igiEB8uC9e7qBSVLuKCpF41+Ni7ZJ3cVK19cEY8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Y/QKN89IWEdO9bTBQ3RFhrYShganUBQ6O5+HgsITFH0=";
   };
 
   pyproject = true;
@@ -29,4 +29,4 @@ buildPythonPackage {
     license = lib.licenses.gpl3Only;
     maintainers = [ lib.maintainers.lukegb ];
   };
-}
+})
