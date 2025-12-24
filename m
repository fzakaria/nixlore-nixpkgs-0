From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gk-cli: remove me as maintainer
Date: Wed, 24 Dec 2025 21:24:27 +0000
Message-ID: <473935.patch.2b62f3f1750d@nixpkgs.nixlore.dev>
In-Reply-To: <473935@nixpkgs.nixlore.dev>
References: <473935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473935/commits/2b62f3f1750de815a9a4c5f24326aabd41d772a3
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gitkraken/gk-cli/issues/136
---
 pkgs/by-name/gk/gk-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gk/gk-cli/package.nix b/pkgs/by-name/gk/gk-cli/package.nix
index 52083ce92625..cce70ae497fe 100644
--- a/pkgs/by-name/gk/gk-cli/package.nix
+++ b/pkgs/by-name/gk/gk-cli/package.nix
@@ -131,7 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.gitkraken.com";
     license = lib.licenses.unfree;
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    maintainers = [ lib.maintainers.pinage404 ];
+    maintainers = [ ];
     mainProgram = "gk";
     platforms = builtins.attrNames finalAttrs.passthru.sources;
   };
