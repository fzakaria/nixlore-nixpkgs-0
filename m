From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.python-telegram-bot: 22.7 -> 22.8
Date: Fri, 02 Oct 2026 08:42:35 +0000
Message-ID: <569373.patch.63b0f7687b6b@nixpkgs.nixlore.dev>
In-Reply-To: <569373@nixpkgs.nixlore.dev>
References: <569373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569373/commits/63b0f7687b6bf40adb88f32c325fb2ec5b93bead
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/python-telegram-bot/python-telegram-bot/blob/v22.8/CHANGES.rst
---
 .../python-modules/python-telegram-bot/default.nix           | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-telegram-bot/default.nix b/pkgs/development/python-modules/python-telegram-bot/default.nix
index 93956d2d3702..c37249128626 100644
--- a/pkgs/development/python-modules/python-telegram-bot/default.nix
+++ b/pkgs/development/python-modules/python-telegram-bot/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "python-telegram-bot";
-  version = "22.7";
+  version = "22.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-telegram-bot";
     repo = "python-telegram-bot";
     tag = "v${version}";
-    hash = "sha256-+mbVN1XFChUMYReHMjQd1tx5gYpP1CWGNtuZCoY9TMo=";
+    hash = "sha256-BfNERx2AuzXi7H3NR5jvaaqTQdnSALo2pf4c/Aen+ao=";
   };
 
   build-system = [
@@ -97,6 +97,7 @@ buildPythonPackage rec {
     "TestInvoice"
     "TestJob"
     "TestKeyboard"
+    "TestLivePhotoWithRequest"
     "TestLocation"
     "TestMask"
     "TestMenu"
