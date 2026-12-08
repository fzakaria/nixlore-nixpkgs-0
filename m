From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktlint: 1.8.0 -> 2.0.0
Date: Tue, 08 Dec 2026 00:11:13 +0000
Message-ID: <599022.patch.410245e8be1a@nixpkgs.nixlore.dev>
In-Reply-To: <599022@nixpkgs.nixlore.dev>
References: <599022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599022/commits/410245e8be1a995955edd67e50e52c0110e63125
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kt/ktlint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kt/ktlint/package.nix b/pkgs/by-name/kt/ktlint/package.nix
index 207452241001..3a4a8cf6afc9 100644
--- a/pkgs/by-name/kt/ktlint/package.nix
+++ b/pkgs/by-name/kt/ktlint/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ktlint";
-  version = "1.8.0";
+  version = "2.0.0";
 
   src = fetchurl {
     url = "https://github.com/pinterest/ktlint/releases/download/${finalAttrs.version}/ktlint";
-    sha256 = "sha256-o/1iAgfVxA2myniblef4I8VOhUt/ref2E+kQlqNwbXU=";
+    sha256 = "sha256-hj+0Sd/z1oKiju+dAO/shufagCKKQToR0jXtp0ckeOU=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
