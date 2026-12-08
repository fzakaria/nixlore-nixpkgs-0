From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tether: 0.3.7 -> 0.3.9
Date: Tue, 08 Dec 2026 09:24:53 +0000
Message-ID: <599130.patch.5584c319dd0d@nixpkgs.nixlore.dev>
In-Reply-To: <599130@nixpkgs.nixlore.dev>
References: <599130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599130/commits/5584c319dd0dd66e255bd6fff4aed1d262034aa1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tether/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tether/package.nix b/pkgs/by-name/te/tether/package.nix
index b87a8d72cfb3..3a5fabab6548 100644
--- a/pkgs/by-name/te/tether/package.nix
+++ b/pkgs/by-name/te/tether/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tether";
-  version = "0.3.7";
+  version = "0.3.9";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "zackb";
     repo = "tether";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lZAjwQJj9uUFuo5hhd/AQqr561bQ90fJSYY1n+wbsNE=";
+    hash = "sha256-a9zGlLTi9JSt/ZZzuXrKZeDR7wHKl9KYmyrJ3OKuP1Y=";
   };
 
   postPatch = ''
