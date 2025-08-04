From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arc-browser: drop `donteatoreo` from maintainers
Date: Mon, 04 Aug 2025 15:25:20 +0000
Message-ID: <430967.patch.0c34cdb87dcf@nixpkgs.nixlore.dev>
In-Reply-To: <430967@nixpkgs.nixlore.dev>
References: <430967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430967/commits/0c34cdb87dcf0cef93c4c6101b1691e3743221a0
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arc-browser/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arc-browser/package.nix b/pkgs/by-name/ar/arc-browser/package.nix
index 81aed72728b6..35d609920f94 100644
--- a/pkgs/by-name/ar/arc-browser/package.nix
+++ b/pkgs/by-name/ar/arc-browser/package.nix
@@ -55,7 +55,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Arc from The Browser Company";
     homepage = "https://arc.net/";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ donteatoreo ];
+    maintainers = with lib.maintainers; [ ];
+    knownVulnerabilities = [ "unmaintained" ];
     platforms = [
       "aarch64-darwin"
       "x86_64-darwin"
