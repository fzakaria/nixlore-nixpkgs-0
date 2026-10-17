From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.psd-tools: drop unused scikit-image dependency
Date: Sat, 17 Oct 2026 14:54:36 +0000
Message-ID: <575293.patch.a0932f27c10a@nixpkgs.nixlore.dev>
In-Reply-To: <575293@nixpkgs.nixlore.dev>
References: <575293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575293/commits/a0932f27c10aadc05590a698ef423cb7e5c68ea1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream stopped using scikit-image in 1.24.0; scaled pattern fills are now resized with Pillow.
---
 pkgs/development/python-modules/psd-tools/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/psd-tools/default.nix b/pkgs/development/python-modules/psd-tools/default.nix
index 4b678c8ac90b..0c69ea2456ec 100644
--- a/pkgs/development/python-modules/psd-tools/default.nix
+++ b/pkgs/development/python-modules/psd-tools/default.nix
@@ -6,7 +6,6 @@
   attrs,
   docopt,
   pillow,
-  scikit-image,
   scipy,
   numpy,
   aggdraw,
@@ -39,7 +38,6 @@ buildPythonPackage rec {
     docopt
     numpy
     pillow
-    scikit-image
     scipy
   ];
 
