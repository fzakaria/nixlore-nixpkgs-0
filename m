From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mhabit: 1.21.0+118 -> 1.21.1+120
Date: Thu, 20 Nov 2025 07:47:58 +0000
Message-ID: <463407.patch.fbbe4ea659ba@nixpkgs.nixlore.dev>
In-Reply-To: <463407@nixpkgs.nixlore.dev>
References: <463407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463407/commits/fbbe4ea659bacbf94ebac1de53b97efe676b1690
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mh/mhabit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mh/mhabit/package.nix b/pkgs/by-name/mh/mhabit/package.nix
index 97deb4ae7e36..8570263518d3 100644
--- a/pkgs/by-name/mh/mhabit/package.nix
+++ b/pkgs/by-name/mh/mhabit/package.nix
@@ -11,13 +11,13 @@ let
 in
 flutter.buildFlutterApplication rec {
   pname = "mhabit";
-  version = "1.21.0+118";
+  version = "1.21.1+120";
 
   src = fetchFromGitHub {
     owner = "FriesI23";
     repo = "mhabit";
     tag = "v${version}";
-    hash = "sha256-ZVuDOLGiigj4fa1kxIJ+vb3OZmrl22YMTvhZ5y7NGyI=";
+    hash = "sha256-ym+xCv7fRwlms2oIvcthyuz53T0LCgigleg1qmLfZVU=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
