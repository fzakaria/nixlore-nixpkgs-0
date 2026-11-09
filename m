From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyannote-metrics: 4.1 -> 4.2.0
Date: Mon, 09 Nov 2026 09:36:00 +0000
Message-ID: <585339.patch.86177ced4f2e@nixpkgs.nixlore.dev>
In-Reply-To: <585339@nixpkgs.nixlore.dev>
References: <585339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585339/commits/86177ced4f2e33b82d0156a020f7a01d46d7d5b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyannote-metrics/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyannote-metrics/default.nix b/pkgs/development/python-modules/pyannote-metrics/default.nix
index 08b9555c5b17..9b8c586efba7 100644
--- a/pkgs/development/python-modules/pyannote-metrics/default.nix
+++ b/pkgs/development/python-modules/pyannote-metrics/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "pyannote-metrics";
-  version = "4.1";
+  version = "4.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyannote";
     repo = "pyannote-metrics";
     tag = version;
-    hash = "sha256-j0rNzHX9xIP9LB2Rk5D0EsD5BOWR4Kp5CEuKi8l8QgY=";
+    hash = "sha256-q2ScNFy0D2XZAri5xWPpBmBZswicUOtzIokBAxTuu9M=";
   };
 
   postPatch = ''
