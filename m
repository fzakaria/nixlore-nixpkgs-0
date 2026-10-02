From: "Sophie D" <commits@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tile-downloader: update src url
Date: Fri, 02 Oct 2026 11:56:32 +0000
Message-ID: <569417.patch.d00032d5e5c5@nixpkgs.nixlore.dev>
In-Reply-To: <569417@nixpkgs.nixlore.dev>
References: <569417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569417/commits/d00032d5e5c57467a3fac023d557574c30d1a02d
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tile-downloader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tile-downloader/package.nix b/pkgs/by-name/ti/tile-downloader/package.nix
index 234f81266238..a64ee3799afe 100644
--- a/pkgs/by-name/ti/tile-downloader/package.nix
+++ b/pkgs/by-name/ti/tile-downloader/package.nix
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   src = fetchFromGitLab {
     domain = "gitlab.scd31.com";
-    owner = "stephen";
+    owner = "sophie";
     repo = "tile-downloader";
     tag = "v${finalAttrs.version}";
     hash = "sha256-+FnLGMUGyuaN7uPRvuounDKwF6pV9NKv3r/ajdKtdCE=";
@@ -39,7 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Multi-threaded raster tile downloader, primarily designed for downloading OSM tiles for usage offline";
     mainProgram = "tile-downloader";
-    homepage = "https://gitlab.scd31.com/stephen/tile-downloader";
+    homepage = "https://gitlab.scd31.com/sophie/tile-downloader";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ n3tcat ];
   };
