From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eos-installer: add missing xz dependency
Date: Thu, 31 Jul 2025 11:00:12 +0000
Message-ID: <429816.patch.455c214d1540@nixpkgs.nixlore.dev>
In-Reply-To: <429816@nixpkgs.nixlore.dev>
References: <429816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429816/commits/455c214d15406f5ab1eefff97c0cb26c18dfd648
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: 6b2e5b947405 ("libtiff: don't propagate unnecessary build inputs")
---
 pkgs/by-name/eo/eos-installer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/eo/eos-installer/package.nix b/pkgs/by-name/eo/eos-installer/package.nix
index 9bdfbccf6a1d..67980799fa91 100644
--- a/pkgs/by-name/eo/eos-installer/package.nix
+++ b/pkgs/by-name/eo/eos-installer/package.nix
@@ -14,6 +14,7 @@
   gtk3,
   systemdMinimal,
   udisks,
+  xz,
 }:
 
 stdenv.mkDerivation rec {
@@ -42,6 +43,7 @@ stdenv.mkDerivation rec {
     gtk3
     systemdMinimal
     udisks
+    xz
   ];
 
   preConfigure = ''
