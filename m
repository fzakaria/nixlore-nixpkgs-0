From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-expression-eval: 0.3.14 -> 0.3.13
Date: Mon, 11 May 2026 16:01:28 +0000
Message-ID: <519066.patch.7ac31391ce10@nixpkgs.nixlore.dev>
In-Reply-To: <519066@nixpkgs.nixlore.dev>
References: <519066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519066/commits/7ac31391ce103d206712c019ea521aeaaacd0711
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/py-expression-eval/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-expression-eval/default.nix b/pkgs/development/python-modules/py-expression-eval/default.nix
index 3cf32c836a13..760ebed62262 100644
--- a/pkgs/development/python-modules/py-expression-eval/default.nix
+++ b/pkgs/development/python-modules/py-expression-eval/default.nix
@@ -6,14 +6,14 @@
 
 buildPythonPackage rec {
   pname = "py-expression-eval";
-  version = "0.3.14";
+  version = "0.3.13";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "axiacore";
     repo = "py-expression-eval";
     rev = "v${version}";
-    sha256 = "YxhZd8V6ofphcNdcbBbrT5mc37O9c6W1mfhsvFVC+KM=";
+    sha256 = "sha256-IKNTJ0FT1EHismpdeDje12RTZ6XYv9gsM08kCIzWJdg=";
   };
 
   meta = {
