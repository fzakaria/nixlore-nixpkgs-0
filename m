From: "Marvin Preuss" <marvin@xsteadfastx.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makemkv: Add expat
Date: Wed, 25 Feb 2026 08:17:52 +0000
Message-ID: <493941.patch.5f7dce0188de@nixpkgs.nixlore.dev>
In-Reply-To: <493941@nixpkgs.nixlore.dev>
References: <493941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493941/commits/5f7dce0188de03a96e6477b3409d36517e111a1d
X-GitHub-Login: xsteadfastx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/makemkv/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/makemkv/package.nix b/pkgs/by-name/ma/makemkv/package.nix
index d41778ef3915..6d4ffd64d016 100644
--- a/pkgs/by-name/ma/makemkv/package.nix
+++ b/pkgs/by-name/ma/makemkv/package.nix
@@ -2,6 +2,7 @@
   autoPatchelfHook,
   common-updater-scripts,
   curl,
+  expat,
   fetchurl,
   ffmpeg,
   lib,
@@ -51,6 +52,7 @@ stdenv.mkDerivation (
       qt5.wrapQtAppsHook
     ];
     buildInputs = [
+      expat
       ffmpeg
       openssl
       qt5.qtbase
