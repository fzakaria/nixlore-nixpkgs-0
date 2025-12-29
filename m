From: "mourogurt" <maxis1191@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtcreator: 18.0.0 -> 18.0.1
Date: Mon, 29 Dec 2025 09:15:14 +0000
Message-ID: <474996.patch.0e97344e08e9@nixpkgs.nixlore.dev>
In-Reply-To: <474996@nixpkgs.nixlore.dev>
References: <474996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474996/commits/0e97344e08e96abe7b9aea4593b4036edf82f54f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bd9068cbba19e0cbd2d11cc4811f88425d240417)
---
 pkgs/development/tools/qtcreator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
index 57a19c5a2e9e..ca44d1d9e78b 100644
--- a/pkgs/development/tools/qtcreator/default.nix
+++ b/pkgs/development/tools/qtcreator/default.nix
@@ -33,10 +33,10 @@
 }:
 let
   pname = "qtcreator";
-  version = "18.0.0";
+  version = "18.0.1";
   src = fetchurl {
     url = "mirror://qt/official_releases/${pname}/${lib.versions.majorMinor version}/${version}/qt-creator-opensource-src-${version}.tar.xz";
-    hash = "sha256-x3O3QRTR+8pmyBuPt5mJKCfn4VQkke1FmqrSeeAlOXM=";
+    hash = "sha256-aQQ2lGfefL4swAk/K8LTfZ6NtNKqXTKblyraXrFzy1E=";
   };
   goModules =
     (buildGoModule {
