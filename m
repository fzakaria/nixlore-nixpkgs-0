From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pdftk: drop maintainer averelld
Date: Sun, 01 Mar 2026 12:43:57 +0000
Message-ID: <495511.patch.942c1e64d3a5@nixpkgs.nixlore.dev>
In-Reply-To: <495511@nixpkgs.nixlore.dev>
References: <495511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495511/commits/942c1e64d3a57adb82c36791b10025fbfa15d3e5
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdftk/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdftk/package.nix b/pkgs/by-name/pd/pdftk/package.nix
index c8c355d29e69..4afe053e0cd8 100644
--- a/pkgs/by-name/pd/pdftk/package.nix
+++ b/pkgs/by-name/pd/pdftk/package.nix
@@ -66,7 +66,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       raskin
-      averelld
     ];
     platforms = lib.platforms.unix;
     mainProgram = "pdftk";
