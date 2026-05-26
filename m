From: "MBanucu" <michael.banucu@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] treefmt: fix formatting
Date: Tue, 26 May 2026 19:14:12 +0000
Message-ID: <524550.patch.fce5389a4c84@nixpkgs.nixlore.dev>
In-Reply-To: <524550@nixpkgs.nixlore.dev>
References: <524550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524550/commits/fce5389a4c844d1bfe58a7846e5725a317ff4a56
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/exfat-raw/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/exfat-raw/default.nix b/pkgs/development/python-modules/exfat-raw/default.nix
index 8625d5775ade..9758fadf0728 100644
--- a/pkgs/development/python-modules/exfat-raw/default.nix
+++ b/pkgs/development/python-modules/exfat-raw/default.nix
@@ -1,7 +1,8 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, setuptools
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
 }:
 
 buildPythonPackage rec {
