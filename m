From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.firedrake-fiat: 2025.4.0 -> Zenodo_20250811.3
Date: Sat, 23 Aug 2025 03:03:38 +0000
Message-ID: <436060.patch.e9ff8aa7384e@nixpkgs.nixlore.dev>
In-Reply-To: <436060@nixpkgs.nixlore.dev>
References: <436060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436060/commits/e9ff8aa7384efca2960a08120b361141d589bcf0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/firedrake-fiat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/firedrake-fiat/default.nix b/pkgs/development/python-modules/firedrake-fiat/default.nix
index 10f348818690..288ed0e986fd 100644
--- a/pkgs/development/python-modules/firedrake-fiat/default.nix
+++ b/pkgs/development/python-modules/firedrake-fiat/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "firdrake-fiat";
-  version = "2025.4.0";
+  version = "Zenodo_20250811.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "firedrakeproject";
     repo = "fiat";
     tag = version;
-    hash = "sha256-i+hDpeg4SYRF7OK6uh1p1gVscyuJ4FjmyUUiLR7P7/A=";
+    hash = "sha256-EFTXiUDYLFNsJSlUzHiNkTeoGBhruJmBi6kXMio7mx0=";
   };
 
   postPatch =
