From: "danrobi11" <48020114+danrobi11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Apply suggestion from @FliegendeWurst
Date: Thu, 07 May 2026 10:49:20 +0000
Message-ID: <517628.patch.cb86f17e19c0@nixpkgs.nixlore.dev>
In-Reply-To: <517628@nixpkgs.nixlore.dev>
References: <517628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517628/commits/cb86f17e19c0cce04fd26c993f2d4e171d4f1ea0
X-GitHub-Login: danrobi11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/ra/ratpoison/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/ratpoison/package.nix b/pkgs/by-name/ra/ratpoison/package.nix
index 4023ac638a30..9b29e13e0f93 100644
--- a/pkgs/by-name/ra/ratpoison/package.nix
+++ b/pkgs/by-name/ra/ratpoison/package.nix
@@ -90,6 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     mainProgram = "ratpoison";
     maintainers = with lib.maintainers; [ danrobi11 ];
-    inherit (libX11.meta) platforms;
+    inherit (libx11.meta) platforms;
   };
 })
