From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dwl: add maintainer evanwporter
Date: Mon, 21 Sep 2026 07:10:01 +0000
Message-ID: <565435.patch.a89c2f31b280@nixpkgs.nixlore.dev>
In-Reply-To: <565435@nixpkgs.nixlore.dev>
References: <565435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565435/commits/a89c2f31b28089cffa5e013335ee7b5f7ef18d15
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dw/dwl/package.nix b/pkgs/by-name/dw/dwl/package.nix
index a91f2bedc620..e9fbbad52450 100644
--- a/pkgs/by-name/dw/dwl/package.nix
+++ b/pkgs/by-name/dw/dwl/package.nix
@@ -126,7 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
       - Tied to as few external dependencies as possible
     '';
     license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ evanwporter ];
     inherit (wayland.meta) platforms;
     mainProgram = "dwl";
   };
