From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/64] uppy-companion: remove me from maintainers
Date: Mon, 23 Mar 2026 19:33:42 +0000
Message-ID: <502781.patch.1c81d89f2f20@nixpkgs.nixlore.dev>
In-Reply-To: <502781@nixpkgs.nixlore.dev>
References: <502781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502781/commits/1c81d89f2f2090d7abda94ef47499bb2e19f53d0
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/uppy-companion/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/up/uppy-companion/package.nix b/pkgs/by-name/up/uppy-companion/package.nix
index 01791714fe0a..b9f0ee323e30 100644
--- a/pkgs/by-name/up/uppy-companion/package.nix
+++ b/pkgs/by-name/up/uppy-companion/package.nix
@@ -71,6 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://uppy.io/";
     license = lib.licenses.mit;
     mainProgram = "companion";
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
