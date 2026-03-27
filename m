From: "Freya Murphy" <freya@freyacat.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unofficial-homestuck-collection: 2.7.2 -> 2.8.0
Date: Fri, 27 Mar 2026 21:23:08 +0000
Message-ID: <504230.patch.4231a9792afc@nixpkgs.nixlore.dev>
In-Reply-To: <504230@nixpkgs.nixlore.dev>
References: <504230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504230/commits/4231a9792afcb9682a5a05fcbc0b02f280b3083f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5f903a934d33de12da10f91cff8ba311e12c7336)
---
 .../by-name/un/unofficial-homestuck-collection/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/un/unofficial-homestuck-collection/package.nix b/pkgs/by-name/un/unofficial-homestuck-collection/package.nix
index b82717f2f5a5..a791d7313f37 100644
--- a/pkgs/by-name/un/unofficial-homestuck-collection/package.nix
+++ b/pkgs/by-name/un/unofficial-homestuck-collection/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   electron,
   fetchFromGitHub,
-  fetchurl,
   fetchYarnDeps,
   fixup-yarn-lock,
   replaceVars,
@@ -15,13 +14,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "unofficial-homestuck-collection";
-  version = "2.7.2";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "GiovanH";
     repo = "unofficial-homestuck-collection";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-0RPZfXdcdBo1OxJU3eSRF7fEO5EYMyJCcAZLEqzDMRk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JHVyg0QIjxPGXf9HsrquV6z6iRCSnw4nHxd+zhNS8H4=";
   };
 
   patches = [
