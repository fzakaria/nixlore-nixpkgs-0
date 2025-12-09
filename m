From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roccat-tools: 5.9.0 -> 5.9.1
Date: Tue, 09 Dec 2025 13:37:06 +0000
Message-ID: <469292.patch.c899f4aa4607@nixpkgs.nixlore.dev>
In-Reply-To: <469292@nixpkgs.nixlore.dev>
References: <469292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469292/commits/c899f4aa46071957043c29cb09fe5e328fa87c4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roccat-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/roccat-tools/package.nix b/pkgs/by-name/ro/roccat-tools/package.nix
index 959637eff371..52490fd76c06 100644
--- a/pkgs/by-name/ro/roccat-tools/package.nix
+++ b/pkgs/by-name/ro/roccat-tools/package.nix
@@ -19,11 +19,11 @@
 
 stdenv.mkDerivation rec {
   pname = "roccat-tools";
-  version = "5.9.0";
+  version = "5.9.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/roccat/${pname}-${version}.tar.bz2";
-    sha256 = "12j02rzbz3iqxprz8cj4kcfcdgnqlva142ci177axqmckcq6crvg";
+    sha256 = "sha256-6bgyr5l7FF1HzPjT5aJSL7xickHJ9jZ73Ulrx3+tQ1o=";
   };
 
   postPatch = ''
