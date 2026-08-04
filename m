From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.petl: enable __structuredAttrs
Date: Tue, 04 Aug 2026 11:05:16 +0000
Message-ID: <549102.patch.d5a9c18291ad@nixpkgs.nixlore.dev>
In-Reply-To: <549102@nixpkgs.nixlore.dev>
References: <549102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549102/commits/d5a9c18291ad03d55ac09c5908453214e5deab29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/petl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/petl/default.nix b/pkgs/development/python-modules/petl/default.nix
index 8e081ef6d524..fadcfca9d596 100644
--- a/pkgs/development/python-modules/petl/default.nix
+++ b/pkgs/development/python-modules/petl/default.nix
@@ -11,6 +11,7 @@ buildPythonPackage (finalAttrs: {
   pname = "petl";
   version = "1.7.22";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "petl-developers";
