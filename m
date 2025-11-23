From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] woeusb-ng: add meta.mainProgram
Date: Sun, 23 Nov 2025 10:36:43 +0000
Message-ID: <464221.patch.55764b2df21e@nixpkgs.nixlore.dev>
In-Reply-To: <464221@nixpkgs.nixlore.dev>
References: <464221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464221/commits/55764b2df21edb7768942e723b69fd261a3eb916
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woeusb-ng/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wo/woeusb-ng/package.nix b/pkgs/by-name/wo/woeusb-ng/package.nix
index 962b49a8434b..f0ea8bc93543 100644
--- a/pkgs/by-name/wo/woeusb-ng/package.nix
+++ b/pkgs/by-name/wo/woeusb-ng/package.nix
@@ -51,6 +51,7 @@ buildPythonApplication rec {
   meta = {
     description = "Tool to create a Windows USB stick installer from a real Windows DVD or image";
     homepage = "https://github.com/WoeUSB/WoeUSB-ng";
+    mainProgram = "woeusb";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ stunkymonkey ];
     platforms = lib.platforms.linux;
