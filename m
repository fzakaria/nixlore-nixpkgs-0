From: "Merikei" <73759842+Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_inkscape-extensions.applytransforms:_0-unstable-202?= =?utf-8?q?1-05-11_=E2=86=92_0-unstable-2024-12-19?=
Date: Fri, 27 Mar 2026 18:02:15 +0000
Message-ID: <504179.patch.a93b717637ea@nixpkgs.nixlore.dev>
In-Reply-To: <504179@nixpkgs.nixlore.dev>
References: <504179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504179/commits/a93b717637ea2fcd646fb1963de93a4e1cc27ef2
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Klowner/inkscape-applytransforms/compare/5b3ed4af0fb66e399e686fc2b649b56db84f6042...979f98dfe199d25ceecff68a86684b941e703e18
---
 .../inkscape/extensions/applytransforms/default.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/inkscape/extensions/applytransforms/default.nix b/pkgs/applications/graphics/inkscape/extensions/applytransforms/default.nix
index 7902306d7b57..552380d664a5 100644
--- a/pkgs/applications/graphics/inkscape/extensions/applytransforms/default.nix
+++ b/pkgs/applications/graphics/inkscape/extensions/applytransforms/default.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "inkscape-applytransforms";
-  version = "0-unstable-2021-05-11";
+  version = "0-unstable-2024-12-19";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -15,8 +15,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "Klowner";
     repo = "inkscape-applytransforms";
-    rev = "5b3ed4af0fb66e399e686fc2b649b56db84f6042";
-    hash = "sha256-XWwkuw+Um/cflRWjIeIgQUxJLrk2DLDmx7K+pMWvIlI=";
+    rev = "979f98dfe199d25ceecff68a86684b941e703e18";
+    hash = "sha256-vRhNsHx5QkJPQgeToh4GRKD7EpMwLnN8QhrAP0WWTjU=";
   };
 
   nativeCheckInputs = [
