From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arc-browser: add maintainer iedame
Date: Fri, 29 Aug 2025 15:38:33 +0000
Message-ID: <438295.patch.deb658cd66c9@nixpkgs.nixlore.dev>
In-Reply-To: <438295@nixpkgs.nixlore.dev>
References: <438295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438295/commits/deb658cd66c9f80520b971b83dbbbd60e10856df
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arc-browser/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arc-browser/package.nix b/pkgs/by-name/ar/arc-browser/package.nix
index 6a1dd83f79f5..42d962995a7c 100644
--- a/pkgs/by-name/ar/arc-browser/package.nix
+++ b/pkgs/by-name/ar/arc-browser/package.nix
@@ -55,8 +55,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Arc from The Browser Company";
     homepage = "https://arc.net/";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ ];
-    knownVulnerabilities = [ "unmaintained" ];
+    maintainers = with lib.maintainers; [ iedame ];
     platforms = [
       "aarch64-darwin"
       "x86_64-darwin"
