From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tessen: update meta.homepage
Date: Sat, 09 Aug 2025 05:43:26 +0000
Message-ID: <432184.patch.1df97d723e3f@nixpkgs.nixlore.dev>
In-Reply-To: <432184@nixpkgs.nixlore.dev>
References: <432184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432184/commits/1df97d723e3f7ec573a5b479a9efa1d7cee79110
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/te/tessen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tessen/package.nix b/pkgs/by-name/te/tessen/package.nix
index f60ee3a7aa68..e660bfa23e3d 100644
--- a/pkgs/by-name/te/tessen/package.nix
+++ b/pkgs/by-name/te/tessen/package.nix
@@ -55,7 +55,7 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   meta = with lib; {
-    homepage = "https://sr.ht/~ayushnix/tessen";
+    homepage = "https://git.sr.ht/~ayushnix/tessen";
     description = "Interactive menu to autotype and copy Pass and GoPass data";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
