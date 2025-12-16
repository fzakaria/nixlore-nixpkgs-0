From: "Philip Trauth" <philip.trauth@ost.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Undid nixfmt import formatting
Date: Tue, 16 Dec 2025 23:26:18 +0000
Message-ID: <471486.patch.8201743aa071@nixpkgs.nixlore.dev>
In-Reply-To: <471486@nixpkgs.nixlore.dev>
References: <471486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471486/commits/8201743aa07170fb5f042210cd06eb0a466d973b
X-GitHub-Login: Drazhar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/complexipy/default.nix      | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/complexipy/default.nix b/pkgs/development/python-modules/complexipy/default.nix
index a570492f089e..df4379cde38b 100644
--- a/pkgs/development/python-modules/complexipy/default.nix
+++ b/pkgs/development/python-modules/complexipy/default.nix
@@ -1,12 +1,12 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, rustPlatform
-, pytest
-, python
-, tomli
-, typer
-,
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  pytest,
+  python,
+  tomli,
+  typer,
 }:
 buildPythonPackage rec {
   pname = "complexipy";
