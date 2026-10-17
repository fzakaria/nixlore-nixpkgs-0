From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pdfium: expose update script
Date: Sat, 17 Oct 2026 23:51:11 +0000
Message-ID: <575442.patch.31233f4f1266@nixpkgs.nixlore.dev>
In-Reply-To: <575442@nixpkgs.nixlore.dev>
References: <575442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575442/commits/31233f4f126647da38283fcdf90077ffc702abea
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfium/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pd/pdfium/package.nix b/pkgs/by-name/pd/pdfium/package.nix
index 9e2a53c4fcfe..bff4bd275b2d 100644
--- a/pkgs/by-name/pd/pdfium/package.nix
+++ b/pkgs/by-name/pd/pdfium/package.nix
@@ -444,6 +444,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit versionInfo;
+    updateScript = ./update.sh;
     fullVersion = lib.concatStringsSep "." (
       map toString [
         versionInfo.major
