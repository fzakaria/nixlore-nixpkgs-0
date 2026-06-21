From: "Rafael Madriz" <rafa@rafaelmadriz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gallery-dl: update homepage and changelog url
Date: Sun, 21 Jun 2026 19:32:13 +0000
Message-ID: <534005.patch.32bb2c093dfd@nixpkgs.nixlore.dev>
In-Reply-To: <534005@nixpkgs.nixlore.dev>
References: <534005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534005/commits/32bb2c093dfd57d4df19bdd71fa0776c5cbb5d28
X-GitHub-Login: rafamadriz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gallery-dl has been moved to Codeberg.

- [Announcement] Moving to Codeberg: https://github.com/mikf/gallery-dl/issues/9374
---
 pkgs/by-name/ga/gallery-dl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gallery-dl/package.nix b/pkgs/by-name/ga/gallery-dl/package.nix
index dc49a388b40a..67627e9308b6 100644
--- a/pkgs/by-name/ga/gallery-dl/package.nix
+++ b/pkgs/by-name/ga/gallery-dl/package.nix
@@ -47,9 +47,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/mikf/gallery-dl/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://codeberg.org/mikf/gallery-dl/src/tag/v${finalAttrs.version}/CHANGELOG.md";
     description = "Command-line program to download image-galleries and -collections from several image hosting sites";
-    homepage = "https://github.com/mikf/gallery-dl";
+    homepage = "https://codeberg.org/mikf/gallery-dl";
     license = lib.licenses.gpl2Only;
     mainProgram = "gallery-dl";
     maintainers = with lib.maintainers; [
