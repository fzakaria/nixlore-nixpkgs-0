From: "otaconix" <stefanhetzwaantje@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youki: update homepage and changelog URLs
Date: Sun, 31 May 2026 16:45:07 +0000
Message-ID: <526414.patch.8664f2af972e@nixpkgs.nixlore.dev>
In-Reply-To: <526414@nixpkgs.nixlore.dev>
References: <526414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526414/commits/8664f2af972e4f5bfbb5ee0696fd5caa5d1bae05
X-GitHub-Login: otaconix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not exactly sure when this happened, but Youki is no longer being maintained under the _containers_ organization on GitHub, and instead in its own _youki-dev_ organization.
---
 pkgs/by-name/yo/youki/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yo/youki/package.nix b/pkgs/by-name/yo/youki/package.nix
index c429e7544ec9..2ccfe1d80c6d 100644
--- a/pkgs/by-name/yo/youki/package.nix
+++ b/pkgs/by-name/yo/youki/package.nix
@@ -57,8 +57,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Container runtime written in Rust";
-    homepage = "https://containers.github.io/youki/";
-    changelog = "https://github.com/containers/youki/releases/tag/v${finalAttrs.version}";
+    homepage = "https://youki-dev.github.io/youki/";
+    changelog = "https://github.com/youki-dev/youki/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ builditluc ];
     platforms = lib.platforms.linux;
