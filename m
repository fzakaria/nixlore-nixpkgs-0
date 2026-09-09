From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verapdf: use composite OR license
Date: Wed, 09 Sep 2026 10:45:20 +0000
Message-ID: <561561.patch.d9c79a1ccdf1@nixpkgs.nixlore.dev>
In-Reply-To: <561561@nixpkgs.nixlore.dev>
References: <561561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561561/commits/d9c79a1ccdf1c7f677c1934a55f0bc31354f8b7b
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verapdf/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/verapdf/package.nix b/pkgs/by-name/ve/verapdf/package.nix
index 893fe71cacb0..694c00d07c94 100644
--- a/pkgs/by-name/ve/verapdf/package.nix
+++ b/pkgs/by-name/ve/verapdf/package.nix
@@ -100,9 +100,8 @@ maven.buildMavenPackage rec {
     changelog = "https://github.com/veraPDF/veraPDF-library/blob/${src.tag}/RELEASENOTES.md";
     description = "Command line and GUI industry supported PDF/A and PDF/UA Validation";
     homepage = "https://github.com/veraPDF/veraPDF-apps";
-    license = [
+    license = lib.licenses.OR [
       lib.licenses.gpl3Plus
-      # or
       lib.licenses.mpl20
     ];
     maintainers = [
