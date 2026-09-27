From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] findent: 4.3.7 -> 4.4.2
Date: Sun, 27 Sep 2026 01:02:02 +0000
Message-ID: <567306.patch.ee8186a7fc04@nixpkgs.nixlore.dev>
In-Reply-To: <567306@nixpkgs.nixlore.dev>
References: <567306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567306/commits/ee8186a7fc049f0a6c631ea07d878a67bc502016
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/findent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/findent/package.nix b/pkgs/by-name/fi/findent/package.nix
index b5f64b2d1f41..c083788b4535 100644
--- a/pkgs/by-name/fi/findent/package.nix
+++ b/pkgs/by-name/fi/findent/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "findent";
-  version = "4.3.7";
+  version = "4.4.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/findent/findent-${finalAttrs.version}.tar.gz";
-    hash = "sha256-4tqLjAwZYbK8nc5MbKp5ytCSRdNjiL6h/ALE7B/YuZg=";
+    hash = "sha256-AFoKjLjiXIqrELo+BzWiawCDUoEEDuTTRTWAyoYE4Hg=";
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
