From: "Philip Trauth" <philip.trauth@ost.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixpkgs-fmt
Date: Tue, 16 Dec 2025 23:26:17 +0000
Message-ID: <471486.patch.ce12c127f75d@nixpkgs.nixlore.dev>
In-Reply-To: <471486@nixpkgs.nixlore.dev>
References: <471486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471486/commits/ce12c127f75d419cf06ede539ff9d627b557d2aa
X-GitHub-Login: Drazhar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/complexipy/default.nix       | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/complexipy/default.nix b/pkgs/development/python-modules/complexipy/default.nix
index 6121cefe0eca..a570492f089e 100644
--- a/pkgs/development/python-modules/complexipy/default.nix
+++ b/pkgs/development/python-modules/complexipy/default.nix
@@ -1,11 +1,12 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  rustPlatform,
-  # Dependencies
-  tomli,
-  typer,
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, rustPlatform
+, pytest
+, python
+, tomli
+, typer
+,
 }:
 buildPythonPackage rec {
   pname = "complexipy";
