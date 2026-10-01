From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcalc: 2.2.1 -> 2.2.2
Date: Thu, 01 Oct 2026 14:12:56 +0000
Message-ID: <569041.patch.9405b046163b@nixpkgs.nixlore.dev>
In-Reply-To: <569041@nixpkgs.nixlore.dev>
References: <569041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569041/commits/9405b046163bc98fca7569f9ad796463e61d98d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lcalc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lc/lcalc/package.nix b/pkgs/by-name/lc/lcalc/package.nix
index 64f591d9f107..c5a7d7731f89 100644
--- a/pkgs/by-name/lc/lcalc/package.nix
+++ b/pkgs/by-name/lc/lcalc/package.nix
@@ -9,14 +9,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.2.1";
+  version = "2.2.2";
   pname = "lcalc";
 
   src = fetchFromGitLab {
     owner = "sagemath";
     repo = "lcalc";
     tag = finalAttrs.version;
-    hash = "sha256-L9502+lwSPLk63C14Pxa8OZWhnY4OqKv9WudZO2vP7E=";
+    hash = "sha256-tG6iTIXaNGaf1bi44JKWLy8aeizwOstpi/49ovKp/fY=";
   };
 
   # upstream ships a patched ltmain.sh from libtool 2.5.4. the patch
