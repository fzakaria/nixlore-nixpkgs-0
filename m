From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] tmate: fix homepage
Date: Fri, 25 Sep 2026 22:34:04 +0000
Message-ID: <566989.patch.7b537436f57b@nixpkgs.nixlore.dev>
In-Reply-To: <566989@nixpkgs.nixlore.dev>
References: <566989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566989/commits/7b537436f57bb2015a2ec0b7c335f6c6c5b5deac
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tm/tmate/package.nix b/pkgs/by-name/tm/tmate/package.nix
index 46ba8b43305f..a72ae4c788db 100644
--- a/pkgs/by-name/tm/tmate/package.nix
+++ b/pkgs/by-name/tm/tmate/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation {
   dontUseCmakeConfigure = true;
 
   meta = {
-    homepage = "https://tmate.io/";
+    homepage = "https://github.com/tmate-io/tmate";
     description = "Instant Terminal Sharing";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
