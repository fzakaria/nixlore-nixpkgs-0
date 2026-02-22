From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3.pkgs.fastprogress: fix build with missing deps
Date: Sun, 22 Feb 2026 22:38:01 +0000
Message-ID: <493151.patch.09ad5a0416ab@nixpkgs.nixlore.dev>
In-Reply-To: <493151@nixpkgs.nixlore.dev>
References: <493151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493151/commits/09ad5a0416ab234d8bd7799e857dd955f14de988
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastprogress/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/fastprogress/default.nix b/pkgs/development/python-modules/fastprogress/default.nix
index ef9251a2608a..b807a51cefd4 100644
--- a/pkgs/development/python-modules/fastprogress/default.nix
+++ b/pkgs/development/python-modules/fastprogress/default.nix
@@ -5,6 +5,8 @@
   setuptools,
   fastcore,
   numpy,
+  fasthtml,
+  ipython,
 }:
 
 buildPythonPackage rec {
@@ -22,6 +24,8 @@ buildPythonPackage rec {
   dependencies = [
     fastcore
     numpy
+    fasthtml
+    ipython
   ];
 
   # no real tests
