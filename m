From: "Thomas Bertels" <3265870+tbertels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eduke32: Fix typo in description; homepage -> https
Date: Mon, 24 Nov 2025 11:48:51 +0000
Message-ID: <464551.patch.b2b56709f825@nixpkgs.nixlore.dev>
In-Reply-To: <464551@nixpkgs.nixlore.dev>
References: <464551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464551/commits/b2b56709f82508b78ff2bb309d634c35447e894f
X-GitHub-Login: tbertels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eduke32/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/eduke32/package.nix b/pkgs/by-name/ed/eduke32/package.nix
index 5b449a5416a6..ad77a3b26da2 100644
--- a/pkgs/by-name/ed/eduke32/package.nix
+++ b/pkgs/by-name/ed/eduke32/package.nix
@@ -179,8 +179,8 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
 
   meta = {
-    description = "Enhanched port of Duke Nukem 3D for various platforms";
-    homepage = "http://eduke32.com";
+    description = "Enhanced port of Duke Nukem 3D for various platforms";
+    homepage = "https://eduke32.com";
     license = with lib.licenses; [ gpl2Plus ];
     maintainers = with lib.maintainers; [
       qubitnano
