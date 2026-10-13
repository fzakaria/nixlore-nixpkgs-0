From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apvlv: fix license
Date: Tue, 13 Oct 2026 20:01:11 +0000
Message-ID: <573743.patch.31061374f2a7@nixpkgs.nixlore.dev>
In-Reply-To: <573743@nixpkgs.nixlore.dev>
References: <573743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573743/commits/31061374f2a7f445bd60b56c10791e95ffb07480
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/ap/apvlv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apvlv/package.nix b/pkgs/by-name/ap/apvlv/package.nix
index 706176c19d82..4b896a6186b7 100644
--- a/pkgs/by-name/ap/apvlv/package.nix
+++ b/pkgs/by-name/ap/apvlv/package.nix
@@ -121,7 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/naihe2010/apvlv/blob/v${finalAttrs.version}/NEWS";
     description = "PDF viewer with Vim-like behaviour";
     homepage = "https://naihe2010.github.io/apvlv/";
-    license = lib.licenses.lgpl2;
+    license = lib.licenses.gpl2Plus;
     longDescription = ''
       apvlv is a PDF/DJVU/UMD/TXT Viewer Under Linux/WIN32
       with Vim-like behaviour.
