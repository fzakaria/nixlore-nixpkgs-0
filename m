From: "axel simon" <git@axelsimon.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] u-boot: 2025.10 -> 2026.01
Date: Fri, 30 Jan 2026 13:42:49 +0000
Message-ID: <485330.patch.6b3e506ef7a4@nixpkgs.nixlore.dev>
In-Reply-To: <485330@nixpkgs.nixlore.dev>
References: <485330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485330/commits/6b3e506ef7a4d7c501030fd51a88f71e75ee4c2a
X-GitHub-Login: axelsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 1c4fab7c75ab..a6a486433f29 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -34,10 +34,10 @@
 }@pkgs:
 
 let
-  defaultVersion = "2025.10";
+  defaultVersion = "2026.01";
   defaultSrc = fetchurl {
     url = "https://ftp.denx.de/pub/u-boot/u-boot-${defaultVersion}.tar.bz2";
-    hash = "sha256-tPAyhI5WzI8hOtWfkTLAhNu7YyvCkXbQJOWCIODv30o=";
+    hash = "sha256-tg1YZc79vHXajaQVbFbEWOAN51pJuAwaLlipbjCtDVQ=";
   };
 
   # Dependencies for the tools need to be included as either native or cross,
