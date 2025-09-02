From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mpdris2: update `meta` and license
Date: Tue, 02 Sep 2025 06:55:02 +0000
Message-ID: <439442.patch.18e12f492901@nixpkgs.nixlore.dev>
In-Reply-To: <439442@nixpkgs.nixlore.dev>
References: <439442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439442/commits/18e12f4929019888b6204d9e83fa307a125a9035
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's GPL-3.0-or-later:
https://github.com/eonpatapon/mpDris2/blob/d73f32c2b74528e94032331cd6cecb0b7e7bcada/src/mpDris2.in.py#L6-L7
---
 pkgs/by-name/mp/mpdris2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpdris2/package.nix b/pkgs/by-name/mp/mpdris2/package.nix
index 4278db15c06c..e1c097a90b65 100644
--- a/pkgs/by-name/mp/mpdris2/package.nix
+++ b/pkgs/by-name/mp/mpdris2/package.nix
@@ -56,12 +56,12 @@ python3.pkgs.buildPythonApplication rec {
 
   patches = [ ./fix-gettext-0.25.patch ];
 
-  meta = with lib; {
+  meta = {
     description = "MPRIS 2 support for mpd";
     homepage = "https://github.com/eonpatapon/mpDris2/";
-    license = licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
     maintainers = [ ];
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
     mainProgram = "mpDris2";
   };
 }
