From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.beets-alternatives: 0.14.3 -> 0.14.4
Date: Fri, 18 Sep 2026 09:42:30 +0000
Message-ID: <564520.patch.17e66a3b6696@nixpkgs.nixlore.dev>
In-Reply-To: <564520@nixpkgs.nixlore.dev>
References: <564520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564520/commits/17e66a3b6696efc040d99c63054a7de83ba77335
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/geigerzaehler/beets-alternatives/compare/v0.14.3...v0.14.4

Changelog: https://github.com/geigerzaehler/beets-alternatives/blob/v0.14.4/CHANGELOG.md
(cherry picked from commit 05263b4ffcbf8dc79a8f5ed11a696bf0b1412c61)
---
 .../development/python-modules/beets-alternatives/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/beets-alternatives/default.nix b/pkgs/development/python-modules/beets-alternatives/default.nix
index 8c44d54315a6..29fbb34be214 100644
--- a/pkgs/development/python-modules/beets-alternatives/default.nix
+++ b/pkgs/development/python-modules/beets-alternatives/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "beets-alternatives";
-  version = "0.14.3";
+  version = "0.14.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "beets-alternatives";
     owner = "geigerzaehler";
     tag = "v${version}";
-    hash = "sha256-DWGBV3kqZM5k64cp0ixN/MH2DU8c/j+KIjqEqS6oR8k=";
+    hash = "sha256-jRVzKqvGvAKn3D3s1KEqF7uh9S28Yw4TarMRVRBB6ug=";
   };
 
   build-system = [
