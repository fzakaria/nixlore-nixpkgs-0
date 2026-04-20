From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.miniaudio: 1.61 -> 1.70
Date: Mon, 20 Apr 2026 05:21:07 +0000
Message-ID: <511643.patch.2f10259346ea@nixpkgs.nixlore.dev>
In-Reply-To: <511643@nixpkgs.nixlore.dev>
References: <511643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511643/commits/2f10259346ea917fc0ecd48105cb26cf0573c065
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/miniaudio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/miniaudio/default.nix b/pkgs/development/python-modules/miniaudio/default.nix
index ab73bccb8a68..da1056999e26 100644
--- a/pkgs/development/python-modules/miniaudio/default.nix
+++ b/pkgs/development/python-modules/miniaudio/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "miniaudio";
-  version = "1.61";
+  version = "1.70";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "irmen";
     repo = "pyminiaudio";
     tag = "v${version}";
-    hash = "sha256-H3o2IWGuMqLrJTzQ7w636Ito6f57WBtMXpXXzrZ7UD8=";
+    hash = "sha256-7i1ORJJwdd/an5IsW/xO1puI/LJJ5WDEdaE8DU4/laQ=";
   };
 
   # TODO: Properly unvendor miniaudio c library
