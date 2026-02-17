From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.adafruit-io: 2.8.0 -> 2.8.2
Date: Tue, 17 Feb 2026 11:42:20 +0000
Message-ID: <491365.patch.8f65a4994abf@nixpkgs.nixlore.dev>
In-Reply-To: <491365@nixpkgs.nixlore.dev>
References: <491365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491365/commits/8f65a4994abf249c43b35ba113eb6ed4322134b2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adafruit/Adafruit_IO_Python/compare/2.8.0...2.8.2
---
 pkgs/development/python-modules/adafruit-io/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adafruit-io/default.nix b/pkgs/development/python-modules/adafruit-io/default.nix
index 84f659f9d4a5..e977d53e94f9 100644
--- a/pkgs/development/python-modules/adafruit-io/default.nix
+++ b/pkgs/development/python-modules/adafruit-io/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "adafruit-io";
-  version = "2.8.0";
+  version = "2.8.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "adafruit";
     repo = "Adafruit_IO_Python";
     tag = version;
-    hash = "sha256-OwTHMyc2ePSdYVuY1h3PY+uDBl6/7fTMXiZC3sZm8fU=";
+    hash = "sha256-JYQKrGg4FRzqq3wy/TqafC16rldvPEi+/xEI7XGvWM8=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
