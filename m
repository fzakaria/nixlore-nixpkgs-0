From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] resources: fix license
Date: Mon, 21 Sep 2026 03:04:44 +0000
Message-ID: <565399.patch.4a9d516560e5@nixpkgs.nixlore.dev>
In-Reply-To: <565399@nixpkgs.nixlore.dev>
References: <565399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565399/commits/4a9d516560e5d7f8d2f1c906dd1b43b06e883264
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 767361c89d6fdde8f36aca3b9b1cb2475e198feb)
---
 pkgs/by-name/re/resources/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
index e246a11f51c2..4946f8f1e76e 100644
--- a/pkgs/by-name/re/resources/package.nix
+++ b/pkgs/by-name/re/resources/package.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/nokyan/resources/releases/tag/v${finalAttrs.version}";
     description = "Monitor your system resources and processes";
     homepage = "https://github.com/nokyan/resources";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.gpl3Plus;
     mainProgram = "resources";
     maintainers = with lib.maintainers; [
       lukas-heiligenbrunner
