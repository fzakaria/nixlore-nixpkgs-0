From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] wiggle: fix homepage
Date: Fri, 25 Sep 2026 22:33:52 +0000
Message-ID: <566989.patch.f34715d95f16@nixpkgs.nixlore.dev>
In-Reply-To: <566989@nixpkgs.nixlore.dev>
References: <566989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566989/commits/f34715d95f162c96ce5038c7045a818838dbf116
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiggle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wiggle/package.nix b/pkgs/by-name/wi/wiggle/package.nix
index 13cb0805f7cc..e1726f37b7d2 100644
--- a/pkgs/by-name/wi/wiggle/package.nix
+++ b/pkgs/by-name/wi/wiggle/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    homepage = "https://blog.neil.brown.name/category/wiggle/";
+    homepage = "https://github.com/neilbrown/wiggle";
     description = "Tool for applying patches with conflicts";
     mainProgram = "wiggle";
     longDescription = ''
