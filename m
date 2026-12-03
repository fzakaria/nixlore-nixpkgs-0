From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.tlds: 2026102900 -> 2026112100
Date: Thu, 03 Dec 2026 23:16:09 +0000
Message-ID: <597254.patch.f1d2f7470f67@nixpkgs.nixlore.dev>
In-Reply-To: <597254@nixpkgs.nixlore.dev>
References: <597254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597254/commits/f1d2f7470f672ca9f781a9b60b1d64cbf5b81757
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 69aa167f0796c7517d3a4db0b8182d53db50ee68)
---
 pkgs/development/python-modules/tlds/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tlds/default.nix b/pkgs/development/python-modules/tlds/default.nix
index d276c5ddf522..d15e501267ef 100644
--- a/pkgs/development/python-modules/tlds/default.nix
+++ b/pkgs/development/python-modules/tlds/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tlds";
-  version = "2026102900";
+  version = "2026112100";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kichik";
     repo = "tlds";
     tag = finalAttrs.version;
-    hash = "sha256-n6pY/Qx7/lyqIgq5L4z3aENVk2x1wFHc2uMv5rr03wk=";
+    hash = "sha256-uL8e8qRxc37anAeciICVTGgQp5Uz+CI9Kbo+AyUAXCg=";
   };
 
   nativeBuildInputs = [ setuptools ];
