From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkvtoolnix-cli: 103.0 -> 104.0
Date: Tue, 24 Nov 2026 01:17:03 +0000
Message-ID: <592372.patch.55bdb561dc3a@nixpkgs.nixlore.dev>
In-Reply-To: <592372@nixpkgs.nixlore.dev>
References: <592372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592372/commits/55bdb561dc3aae95138ebf441f232306cf645ef6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mkvtoolnix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mk/mkvtoolnix/package.nix b/pkgs/by-name/mk/mkvtoolnix/package.nix
index c5bb36281e44..49f95225808f 100644
--- a/pkgs/by-name/mk/mkvtoolnix/package.nix
+++ b/pkgs/by-name/mk/mkvtoolnix/package.nix
@@ -49,13 +49,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mkvtoolnix";
-  version = "103.0";
+  version = "104.0";
 
   src = fetchFromCodeberg {
     owner = "mbunkus";
     repo = "mkvtoolnix";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-gE6G3L7GZZjIdQk/UUjY5P86tkA2eDCR7inovZuESzo=";
+    hash = "sha256-4qp/kkKeVVKjP+hzkeyvaTRhJ7f4aKjbXvEbdEAxVLo=";
   };
 
   passthru = {
