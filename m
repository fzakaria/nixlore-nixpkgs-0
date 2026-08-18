From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skrooge: 26.4.0 -> 26.8.0
Date: Tue, 18 Aug 2026 23:14:45 +0000
Message-ID: <554104.patch.b67c81d53c9d@nixpkgs.nixlore.dev>
In-Reply-To: <554104@nixpkgs.nixlore.dev>
References: <554104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554104/commits/b67c81d53c9d90f22bd25eacf38bc987f1ae2e90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skrooge/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sk/skrooge/package.nix b/pkgs/by-name/sk/skrooge/package.nix
index 3c36ba4a39d3..b88e5b33a48f 100644
--- a/pkgs/by-name/sk/skrooge/package.nix
+++ b/pkgs/by-name/sk/skrooge/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "skrooge";
-  version = "26.4.0";
+  version = "26.8.0";
 
   src = fetchurl {
     url = "mirror://kde/stable/skrooge/skrooge-${finalAttrs.version}.tar.xz";
-    hash = "sha256-TkrFiXZUsp+sTt3bW1lrKqJvNvBI8Jo8R8x947SdjCI=";
+    hash = "sha256-IzIjT4tn3ZXmPtfK8hBCpNJ5Jympp/H1zVLBBAVQs1M=";
   };
 
   nativeBuildInputs = with kdePackages; [
