From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] times-newer-roman: fix unstable version scheme
Date: Mon, 14 Sep 2026 13:33:56 +0000
Message-ID: <563210.patch.02ecc0d3a1a0@nixpkgs.nixlore.dev>
In-Reply-To: <563210@nixpkgs.nixlore.dev>
References: <563210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563210/commits/02ecc0d3a1a035ca35a2cab1e0bf230da05e9d1e
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/times-newer-roman/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/times-newer-roman/package.nix b/pkgs/by-name/ti/times-newer-roman/package.nix
index 22501cca0dca..7c497cf2788b 100644
--- a/pkgs/by-name/ti/times-newer-roman/package.nix
+++ b/pkgs/by-name/ti/times-newer-roman/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "times-newer-roman";
-  version = "unstable-2018-09-11";
+  version = "0-unstable-2018-09-11";
 
   src = fetchzip {
     url = "https://web.archive.org/web/20210609022835/https://timesnewerroman.com/assets/TimesNewerRoman.zip";
