From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylookyloo: 1.40.1 -> 1.41.0
Date: Wed, 19 Aug 2026 10:44:05 +0000
Message-ID: <554247.patch.011de649b506@nixpkgs.nixlore.dev>
In-Reply-To: <554247@nixpkgs.nixlore.dev>
References: <554247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554247/commits/011de649b50686bad10d433044395508dffa904d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylookyloo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylookyloo/default.nix b/pkgs/development/python-modules/pylookyloo/default.nix
index 010dda0e6fcf..351a21596246 100644
--- a/pkgs/development/python-modules/pylookyloo/default.nix
+++ b/pkgs/development/python-modules/pylookyloo/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylookyloo";
-  version = "1.40.1";
+  version = "1.41.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Lookyloo";
     repo = "PyLookyloo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iVlLLpfzrTK4SWZCFuv8+VS1ckvEVc4LayRrKCrbS6I=";
+    hash = "sha256-xkT6Ih/J64TkaARqIZV6lxnI0JN4TFHhflrYVIVo6oU=";
   };
 
   build-system = [ poetry-core ];
