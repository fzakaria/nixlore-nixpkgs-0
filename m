From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.schemdraw: 0.22 -> 0.23
Date: Mon, 01 Jun 2026 00:16:18 +0000
Message-ID: <526557.patch.88af445ecc2b@nixpkgs.nixlore.dev>
In-Reply-To: <526557@nixpkgs.nixlore.dev>
References: <526557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526557/commits/88af445ecc2bd8faaaedb3b1178ef4561bfbdf4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/schemdraw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/schemdraw/default.nix b/pkgs/development/python-modules/schemdraw/default.nix
index cab4e58a4ebf..38e2ee2bad65 100644
--- a/pkgs/development/python-modules/schemdraw/default.nix
+++ b/pkgs/development/python-modules/schemdraw/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "schemdraw";
-  version = "0.22";
+  version = "0.23";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cdelker";
     repo = "schemdraw";
     tag = version;
-    hash = "sha256-trhpPv9x+S4d9AHT52/uvuCDOX4tJj6EhPzYBxtzyeQ=";
+    hash = "sha256-NAvJDrJKf4CYs9W4zdNAU8WnuXlCK6FU44+5flWzyAk=";
   };
 
   build-system = [ setuptools ];
