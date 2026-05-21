From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.conda-libmamba-solver: 25.11.0 -> 26.4.2
Date: Thu, 21 May 2026 19:22:02 +0000
Message-ID: <522767.patch.7c21402d9ac9@nixpkgs.nixlore.dev>
In-Reply-To: <522767@nixpkgs.nixlore.dev>
References: <522767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522767/commits/7c21402d9ac902ab4eb9738cf41396de333d0ae6
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/conda/conda-libmamba-solver/blob/26.4.2/CHANGELOG.md

diff: https://github.com/conda/conda-libmamba-solver/compare/25.11.0...26.4.2
---
 .../python-modules/conda-libmamba-solver/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/conda-libmamba-solver/default.nix b/pkgs/development/python-modules/conda-libmamba-solver/default.nix
index 7220bb94f1aa..7c58c473dded 100644
--- a/pkgs/development/python-modules/conda-libmamba-solver/default.nix
+++ b/pkgs/development/python-modules/conda-libmamba-solver/default.nix
@@ -12,7 +12,7 @@
 }:
 buildPythonPackage rec {
   pname = "conda-libmamba-solver";
-  version = "25.11.0";
+  version = "26.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "conda";
     repo = "conda-libmamba-solver";
     tag = version;
-    hash = "sha256-t4mwQ9nsduicT1sL1TQLbuCoS4r7K/GaXyBFOO+3/m8=";
+    hash = "sha256-8+BIUQp2tg50P0UDjzBvywg8/mDelDYMtp/ejEcMH20=";
   };
 
   build-system = [
