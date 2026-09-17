From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feather: 2.8.1 -> 2.9.1
Date: Thu, 17 Sep 2026 13:08:00 +0000
Message-ID: <564208.patch.b0aafcb9e319@nixpkgs.nixlore.dev>
In-Reply-To: <564208@nixpkgs.nixlore.dev>
References: <564208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564208/commits/b0aafcb9e3192c285b7293ee0d6c3c47490890ec
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feather/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/fe/feather/package.nix b/pkgs/by-name/fe/feather/package.nix
index 6af4f3ef3c02..b9470d2be3c7 100644
--- a/pkgs/by-name/fe/feather/package.nix
+++ b/pkgs/by-name/fe/feather/package.nix
@@ -24,24 +24,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "feather";
-  version = "2.8.1";
+  version = "2.9.1";
 
   src = fetchFromGitHub {
     owner = "feather-wallet";
     repo = "feather";
     tag = finalAttrs.version;
-    hash = "sha256-DZBRZBcoba32Z/bFThn/9siC8VESg5gdfoFO4Nw8JqM=";
+    hash = "sha256-/rnQw+SNMpFROJln/Sv2RgJlRxa8PnZMs4HfIAxP9VY=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "0001-zxing-3-compat.patch";
-      url = "https://github.com/feather-wallet/feather/commit/9b17ffd1f783689c835da3ce22996a25d8221806.patch?full_index=1";
-      hash = "sha256-o4Tq6Dg5xrkF1eoGw0uuN9GiW4+FCnswx6//PYYA34w=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
