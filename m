From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.qtstyleplugins: fix unstable version scheme
Date: Mon, 14 Sep 2026 13:35:36 +0000
Message-ID: <563212.patch.4c710a319c07@nixpkgs.nixlore.dev>
In-Reply-To: <563212@nixpkgs.nixlore.dev>
References: <563212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563212/commits/4c710a319c07817a73bd0a44c81eb7b0fca4acf7
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qtstyleplugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qtstyleplugins/default.nix b/pkgs/development/libraries/qtstyleplugins/default.nix
index 1af92dedd108..dc6f143aea80 100644
--- a/pkgs/development/libraries/qtstyleplugins/default.nix
+++ b/pkgs/development/libraries/qtstyleplugins/default.nix
@@ -10,7 +10,7 @@
 
 mkDerivation {
   pname = "qtstyleplugins";
-  version = "unstable-2017-03-11";
+  version = "5.0.0-unstable-2017-03-11";
 
   src = fetchFromGitHub {
     owner = "qt";
