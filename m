From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubports-pdk: 0-unstable-2026-07-23 -> 0-unstable-2026-11-04
Date: Mon, 16 Nov 2026 13:50:09 +0000
Message-ID: <589024.patch.d82cba708c8d@nixpkgs.nixlore.dev>
In-Reply-To: <589024@nixpkgs.nixlore.dev>
References: <589024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589024/commits/d82cba708c8dd7657be81f94646911f06a43309b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ub/ubports-pdk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ub/ubports-pdk/package.nix b/pkgs/by-name/ub/ubports-pdk/package.nix
index a298d520441d..42edf0791539 100644
--- a/pkgs/by-name/ub/ubports-pdk/package.nix
+++ b/pkgs/by-name/ub/ubports-pdk/package.nix
@@ -15,13 +15,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ubports-pdk";
-  version = "0-unstable-2026-07-23";
+  version = "0-unstable-2026-11-04";
 
   src = fetchFromGitHub {
     owner = "ubports";
     repo = "ubports-pdk";
-    rev = "c9a85c691589029ba4b256dd78b430301facc7ba";
-    hash = "sha256-GhZo6xml8Rw41tRUIU0B0KsyDgn8DMtchcVVf3g6E+4=";
+    rev = "79dbd66f3cbe4c37c0227d12766f0d130fb0fe49";
+    hash = "sha256-AfLf8cAbKjfU5UFS8ZkyR704d9K9hA/FltBQim/GEjE=";
   };
 
   strictDeps = true;
