From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] lxqt.libdbusmenu-lxqt: unbreak on darwin
Date: Tue, 01 Dec 2026 13:00:40 +0000
Message-ID: <596097.patch.ba97c44c3bd9@nixpkgs.nixlore.dev>
In-Reply-To: <596097@nixpkgs.nixlore.dev>
References: <596097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596097/commits/ba97c44c3bd99d464d9d9bcf537a78ab2cbc6dfe
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/desktops/lxqt/libdbusmenu-lxqt/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/desktops/lxqt/libdbusmenu-lxqt/default.nix b/pkgs/desktops/lxqt/libdbusmenu-lxqt/default.nix
index e569a923ef9f..f8163dbf99e9 100644
--- a/pkgs/desktops/lxqt/libdbusmenu-lxqt/default.nix
+++ b/pkgs/desktops/lxqt/libdbusmenu-lxqt/default.nix
@@ -33,7 +33,6 @@ stdenv.mkDerivation rec {
   passthru.updateScript = gitUpdater { };
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Qt implementation of the DBusMenu protocol";
     homepage = "https://github.com/lxqt/libdbusmenu-lxqt";
     license = lib.licenses.lgpl21Plus;
