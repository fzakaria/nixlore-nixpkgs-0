From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf_36: 36.0 -> 36.1
Date: Tue, 01 Sep 2026 09:35:37 +0000
Message-ID: <558737.patch.8af2ab805483@nixpkgs.nixlore.dev>
In-Reply-To: <558737@nixpkgs.nixlore.dev>
References: <558737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558737/commits/8af2ab805483fa830e186f59948a9e2906dba939
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/protocolbuffers/protobuf/compare/v36.0...v36.1

Changelog: https://github.com/protocolbuffers/protobuf/releases/tag/v36.1
---
 pkgs/development/libraries/protobuf/36.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/36.nix b/pkgs/development/libraries/protobuf/36.nix
index aa7491b463dd..0be0c9a8404e 100644
--- a/pkgs/development/libraries/protobuf/36.nix
+++ b/pkgs/development/libraries/protobuf/36.nix
@@ -2,8 +2,8 @@
 
 callPackage ./generic.nix (
   {
-    version = "36.0";
-    hash = "sha256-VGXFfqLm7IEJ9MQpMYhdVW5qPZbrYZ6q+0Y1TqQkjks=";
+    version = "36.1";
+    hash = "sha256-SB17YwMdkCp4jPcX5Csf13IUGVNLaqwH5YJXugAeqMY=";
   }
   // args
 )
