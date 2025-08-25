From: "Rafael Ieda" <60272+iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arc-browser: add maintainer iedame
Date: Mon, 25 Aug 2025 04:07:32 +0000
Message-ID: <436669.patch.b51e5561e2ab@nixpkgs.nixlore.dev>
In-Reply-To: <436669@nixpkgs.nixlore.dev>
References: <436669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436669/commits/b51e5561e2abc270a0c0719ef384b8c5d74c8bdd
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arc-browser/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arc-browser/package.nix b/pkgs/by-name/ar/arc-browser/package.nix
index 8dcedf453eb2..c007d3097603 100644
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
