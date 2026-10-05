From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libraw: specify meta.changelog
Date: Mon, 05 Oct 2026 11:23:23 +0000
Message-ID: <570475.patch.b95e32239065@nixpkgs.nixlore.dev>
In-Reply-To: <570475@nixpkgs.nixlore.dev>
References: <570475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570475/commits/b95e32239065c95b4f60b54bf0407ed118406121
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libraw/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libraw/package.nix b/pkgs/by-name/li/libraw/package.nix
index 8ea07fc83bef..18b3ebe86de4 100644
--- a/pkgs/by-name/li/libraw/package.nix
+++ b/pkgs/by-name/li/libraw/package.nix
@@ -53,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Library for reading RAW files obtained from digital photo cameras (CRW/CR2, NEF, RAF, DNG, and others)";
     homepage = "https://www.libraw.org/";
+    changelog = "https://www.libraw.org/download#changelog";
     license = with lib.licenses; [
       cddl
       lgpl2Plus
