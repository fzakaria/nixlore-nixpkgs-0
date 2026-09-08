From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ioq3-scion: add license
Date: Tue, 08 Sep 2026 19:01:43 +0000
Message-ID: <561379.patch.797141efe76f@nixpkgs.nixlore.dev>
In-Reply-To: <561379@nixpkgs.nixlore.dev>
References: <561379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561379/commits/797141efe76f03ea125a356f97ce33965b0c9025
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/ioq3-scion/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/io/ioq3-scion/package.nix b/pkgs/by-name/io/ioq3-scion/package.nix
index c400c479b4ae..995e945279fe 100644
--- a/pkgs/by-name/io/ioq3-scion/package.nix
+++ b/pkgs/by-name/io/ioq3-scion/package.nix
@@ -25,5 +25,6 @@ ioquake3.overrideAttrs (old: {
     homepage = "https://github.com/lschulz/ioq3-scion";
     maintainers = with lib.maintainers; [ matthewcroughan ];
     platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Plus;
   };
 })
