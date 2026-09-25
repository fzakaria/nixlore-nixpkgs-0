From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] rotp: fix homepage
Date: Fri, 25 Sep 2026 22:34:14 +0000
Message-ID: <566993.patch.368bd947c787@nixpkgs.nixlore.dev>
In-Reply-To: <566993@nixpkgs.nixlore.dev>
References: <566993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566993/commits/368bd947c787f63c45b0b3751e94bf66be232a6c
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rotp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rotp/package.nix b/pkgs/by-name/ro/rotp/package.nix
index 171eb688bdcc..4a8a8d913b17 100644
--- a/pkgs/by-name/ro/rotp/package.nix
+++ b/pkgs/by-name/ro/rotp/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = ''Open-source modernization of the 1993 classic "Master of Orion", written in Java'';
-    homepage = "https://www.remnantsoftheprecursors.com/";
+    homepage = "https://github.com/rayfowler/rotp-public";
 
     # See LICENSE file in source repo for more details.
     license = with lib.licenses; [
