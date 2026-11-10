From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixVersions.git: 2.36pre20261020_f3f18483 -> 2.36pre20261109_16fa212a
Date: Tue, 10 Nov 2026 16:26:39 +0000
Message-ID: <586229.patch.602c557a82be@nixpkgs.nixlore.dev>
In-Reply-To: <586229@nixpkgs.nixlore.dev>
References: <586229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586229/commits/602c557a82be22c19b022302b4d6f5ee70c32b5b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3aab09165572802cdf0318a6b4cd53c21a7ca5a4)
---
 pkgs/tools/package-management/nix/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index f6424e30408a..5ea948c511e7 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -229,14 +229,14 @@ lib.makeExtensible (
 
       nixComponents_git =
         (nixDependencies.callPackage ./modular/packages.nix rec {
-          version = "2.36pre20261020_${lib.substring 0 8 src.rev}";
+          version = "2.36pre20261109_${lib.substring 0 8 src.rev}";
           inherit teams;
           otherSplices = generateSplicesForNixComponents "nixComponents_git";
           src = fetchFromGitHub {
             owner = "NixOS";
             repo = "nix";
-            rev = "f3f184834895f45030d69f20a311b2eac99ebf1d";
-            hash = "sha256-TyuLrhxjzHjIYWtpBgSHi8wdKw7ciLiyfrdfJe33uEc=";
+            rev = "16fa212a96192479593620e9b928733aaf7a2a6d";
+            hash = "sha256-htJYfCUGYt+jqedG5ck2BrWAUW1MkSTcqL7mbSPZh4E=";
           };
         }).appendPatches
           patches_common;
