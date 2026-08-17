From: "Muhammad Talal Anwar" <noreply@talal.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remnote: 1.27.32 -> 1.28.0
Date: Mon, 17 Aug 2026 13:02:29 +0000
Message-ID: <553651.patch.306915e111d3@nixpkgs.nixlore.dev>
In-Reply-To: <553651@nixpkgs.nixlore.dev>
References: <553651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553651/commits/306915e111d3458c71ab34c549084ee03c506777
X-GitHub-Login: talal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remnote/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/remnote/package.nix b/pkgs/by-name/re/remnote/package.nix
index f96b61e52e71..5c5d5a155572 100644
--- a/pkgs/by-name/re/remnote/package.nix
+++ b/pkgs/by-name/re/remnote/package.nix
@@ -8,11 +8,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "remnote";
-  version = "1.27.32";
+  version = "1.28.0";
 
   src = fetchurl {
     url = "https://download2.remnote.io/remnote-desktop2/RemNote-${finalAttrs.version}.AppImage";
-    hash = "sha256-CwiQFMu/N+Dj8pntSMy8OjjCfbgZBSV2pEBRPk7njfs=";
+    hash = "sha256-ufoxkQhlrf2BSf/D3whS3tfKlkfle0KHwJR/amEpads=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
