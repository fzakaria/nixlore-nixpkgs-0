From: "Socks!" <jjones213067@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update package.nix
Date: Mon, 18 May 2026 06:10:19 +0000
Message-ID: <521456.patch.6cad06afa6c5@nixpkgs.nixlore.dev>
In-Reply-To: <521456@nixpkgs.nixlore.dev>
References: <521456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521456/commits/6cad06afa6c56f94bda827004e254f07697cf6cf
X-GitHub-Login: duckysocks22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/greenlight/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
index 2fc9bc801a87..80373143e5d2 100644
--- a/pkgs/by-name/gr/greenlight/package.nix
+++ b/pkgs/by-name/gr/greenlight/package.nix
@@ -12,7 +12,6 @@ appimageTools.wrapType2 rec {
   inherit pname version src;
 
   extraInstallCommands = ''
-    # 1. Create the target directories in your package output
     mkdir -p $out/share/applications
     mkdir -p $out/share/icons/hicolor/512x512/apps
     cp ${appimageContents}/greenlight-desktop.desktop $out/share/applications/${pname}.desktop
@@ -22,7 +21,7 @@ appimageTools.wrapType2 rec {
       --replace-fail 'Icon=greenlight-desktop' 'Icon=${pname}'
   '';
   meta = {
-    description = "Viewer for electronic invoices";
+    description = "Greenlight is an open-source client for xCloud and Xbox home streaming made in Typescript. ";
     homepage = "https://github.com/unknownskl/greenlight";
     downloadPage = "https://github.com/unknownskl/greenlight/releases";
     license = lib.licenses.mit;
