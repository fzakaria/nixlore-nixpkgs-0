From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.multitasking: 0.0.12 -> 0.0.13
Date: Fri, 24 Apr 2026 23:53:23 +0000
Message-ID: <513231.patch.5a9425c7d6b8@nixpkgs.nixlore.dev>
In-Reply-To: <513231@nixpkgs.nixlore.dev>
References: <513231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513231/commits/5a9425c7d6b8c6f942c5eaafe886df9674b0ad79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/multitasking/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/multitasking/default.nix b/pkgs/development/python-modules/multitasking/default.nix
index d57f0bce0aa8..ef8541f93002 100644
--- a/pkgs/development/python-modules/multitasking/default.nix
+++ b/pkgs/development/python-modules/multitasking/default.nix
@@ -6,13 +6,13 @@
 
 buildPythonPackage rec {
   pname = "multitasking";
-  version = "0.0.12";
+  version = "0.0.13";
   format = "setuptools";
 
   # GitHub source releases aren't tagged
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-L7ovqO2MS4XiJ8XdfcQcfWWN47byR5JzFhdaVzSbhNE=";
+    hash = "sha256-2Ja134d8nKXu3b8OWZQSRpTWy1NaummPsjNExwJRVaE=";
   };
 
   doCheck = false; # No tests included
