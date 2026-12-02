From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slint-viewer: 1.19.0 -> 1.19.1
Date: Wed, 02 Dec 2026 00:02:47 +0000
Message-ID: <596347.patch.b4533a66f687@nixpkgs.nixlore.dev>
In-Reply-To: <596347@nixpkgs.nixlore.dev>
References: <596347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596347/commits/b4533a66f687269faf3dcd634940461f2ce47ef5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slint-viewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slint-viewer/package.nix b/pkgs/by-name/sl/slint-viewer/package.nix
index 7448ce798be8..92a229283891 100644
--- a/pkgs/by-name/sl/slint-viewer/package.nix
+++ b/pkgs/by-name/sl/slint-viewer/package.nix
@@ -21,14 +21,14 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "slint-viewer";
-  version = "1.19.0";
+  version = "1.19.1";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-1oazE2WEuEgRr6tJVBy89VqPc3A0jZ+qCYdtgx+NCwg=";
+    hash = "sha256-WZAobGHRg3GV5QWSRdIj6pLfmd20ZhLZ2FJn4gcslLg=";
   };
 
-  cargoHash = "sha256-UyYmXHejolkBuN9Q5pxyvfBCuaqkq3wSq19JMhrXlxA=";
+  cargoHash = "sha256-FJjbSHQzLKHR2Hy59ZZjPkb/46xk/5kCob2oYLP2NaY=";
 
   buildInputs = [
     qt6.qtbase
