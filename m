From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-cmake: set license
Date: Mon, 04 May 2026 09:42:00 +0000
Message-ID: <516405.patch.3f537bf6f8cd@nixpkgs.nixlore.dev>
In-Reply-To: <516405@nixpkgs.nixlore.dev>
References: <516405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516405/commits/3f537bf6f8cd7a0db70276467b3baf8f50d84a46
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/voldikss/coc-cmake
---
 pkgs/by-name/co/coc-cmake/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/co/coc-cmake/package.nix b/pkgs/by-name/co/coc-cmake/package.nix
index ba9d4484ef85..c50ab33dad33 100644
--- a/pkgs/by-name/co/coc-cmake/package.nix
+++ b/pkgs/by-name/co/coc-cmake/package.nix
@@ -55,4 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  meta = {
+    license = lib.licenses.mit;
+  };
 })
