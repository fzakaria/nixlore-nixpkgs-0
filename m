From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hyperglot: fix eval
Date: Tue, 10 Nov 2026 17:58:21 +0000
Message-ID: <586295.patch.e161b59be718@nixpkgs.nixlore.dev>
In-Reply-To: <586295@nixpkgs.nixlore.dev>
References: <586295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586295/commits/e161b59be718d3c6f1ebd5545d35dc263881e13e
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hyperglot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hyperglot/default.nix b/pkgs/development/python-modules/hyperglot/default.nix
index 549eaacf324b..46501a09c60c 100644
--- a/pkgs/development/python-modules/hyperglot/default.nix
+++ b/pkgs/development/python-modules/hyperglot/default.nix
@@ -2,7 +2,7 @@
   lib,
   nix-update-script,
   fetchFromGitHub,
-  buildPythonApplication,
+  buildPythonPackage,
   setuptools,
   pytestCheckHook,
   click,
@@ -12,7 +12,7 @@
   colorlog,
   packaging,
 }:
-buildPythonApplication rec {
+buildPythonPackage rec {
   pname = "hyperglot";
   version = "0.8.1";
   pyproject = true;
