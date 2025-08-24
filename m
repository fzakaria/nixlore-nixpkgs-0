From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mpfshell: 2020-04-11 -> 0.9.3-unstable-2025-01-09
Date: Sun, 24 Aug 2025 13:30:44 +0000
Message-ID: <436473.patch.c22e6e5b29a4@nixpkgs.nixlore.dev>
In-Reply-To: <436473@nixpkgs.nixlore.dev>
References: <436473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436473/commits/c22e6e5b29a436d110b9431afbba3d545a97cc5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpfshell/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mp/mpfshell/package.nix b/pkgs/by-name/mp/mpfshell/package.nix
index 41d93206afd8..39371525a234 100644
--- a/pkgs/by-name/mp/mpfshell/package.nix
+++ b/pkgs/by-name/mp/mpfshell/package.nix
@@ -5,15 +5,15 @@
 }:
 
 python3Packages.buildPythonPackage {
-  pname = "mpfshell-unstable";
-  version = "2020-04-11";
+  pname = "mpfshell";
+  version = "0.9.3-unstable-2025-01-09";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wendlers";
     repo = "mpfshell";
-    rev = "429469fcccbda770fddf7a4277f5db92b1217664";
-    sha256 = "0md6ih9vp65dacqy8gki3b2p4v76xb9ijqmxymk4b4f9z684x2m7";
+    rev = "d290096ede985e8730b2ed02d130befdb65fde4e";
+    hash = "sha256-+AUlBHCzxDKatXrDmmBsf0g4cKZaa9Ui92M0d+49rKo=";
   };
 
   build-system = with python3Packages; [ setuptools ];
