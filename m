From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] altus: 5.8.4 -> 5.8.5
Date: Sat, 05 Dec 2026 06:43:31 +0000
Message-ID: <597820.patch.460619019ddb@nixpkgs.nixlore.dev>
In-Reply-To: <597820@nixpkgs.nixlore.dev>
References: <597820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597820/commits/460619019ddb7635ade846599f3fa54920218667
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/altus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/altus/package.nix b/pkgs/by-name/al/altus/package.nix
index fe9d30dca40a..a3323cab38b8 100644
--- a/pkgs/by-name/al/altus/package.nix
+++ b/pkgs/by-name/al/altus/package.nix
@@ -7,11 +7,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "altus";
-  version = "5.8.4";
+  version = "5.8.5";
   src = fetchurl {
     name = "altus-${finalAttrs.version}.AppImage";
     url = "https://github.com/amanharwara/altus/releases/download/${finalAttrs.version}/Altus-${finalAttrs.version}.AppImage";
-    hash = "sha256-ZaAM4yXBYZMt0amz9TC4sFOfkZwXLIbRtxgk0SgdhVw=";
+    hash = "sha256-OwkFDNpoUvlgGIuf8qIZMjGBIgbJDCS7HZqPzcK83n8=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
