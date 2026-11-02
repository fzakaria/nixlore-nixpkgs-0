From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ioquake3: 0-unstable-2026-07-19 -> 0-unstable-2026-11-04
Date: Mon, 02 Nov 2026 14:39:13 +0000
Message-ID: <582257.patch.b81d6cb4dc75@nixpkgs.nixlore.dev>
In-Reply-To: <582257@nixpkgs.nixlore.dev>
References: <582257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582257/commits/b81d6cb4dc75334bdaad28a292f1c846b7413b85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/ioquake3/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/io/ioquake3/package.nix b/pkgs/by-name/io/ioquake3/package.nix
index 44aac924ac43..2c7c5100ddac 100644
--- a/pkgs/by-name/io/ioquake3/package.nix
+++ b/pkgs/by-name/io/ioquake3/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ioquake3";
-  version = "0-unstable-2026-07-19";
+  version = "0-unstable-2026-11-04";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -32,8 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ioquake";
     repo = "ioq3";
-    rev = "588393618dbc82e7207c21c6ddecca229944a03a";
-    hash = "sha256-BiyBg+Jy8V2v119NqcX/YUwDb8zZdq7+FfjWNenaEA4=";
+    rev = "52088b9eae247d8e321c8dc1fb49a879652854f9";
+    hash = "sha256-q30yY4aKriB1rmJ3wnUXzbzf/Ba4aiW0/rtYW4/CCGY=";
   };
 
   nativeBuildInputs = [
