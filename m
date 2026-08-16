From: "3JlOy_PYCCKUI" <3jl0y_pycckui@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vtm: adopt
Date: Sun, 16 Aug 2026 22:27:32 +0000
Message-ID: <553460.patch.fdf8bfaf4834@nixpkgs.nixlore.dev>
In-Reply-To: <553460@nixpkgs.nixlore.dev>
References: <553460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553460/commits/fdf8bfaf483474026430d58d9d6cfb8f8ab70494
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vt/vtm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vt/vtm/package.nix b/pkgs/by-name/vt/vtm/package.nix
index f38aa57e7c66..fd9a5def9fcc 100644
--- a/pkgs/by-name/vt/vtm/package.nix
+++ b/pkgs/by-name/vt/vtm/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/directvt/vtm";
     license = lib.licenses.mit;
     mainProgram = "vtm";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ _3JlOy-PYCCKUi ];
     platforms = lib.platforms.all;
   };
 })
