From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] sympa: fix homepage
Date: Sat, 26 Sep 2026 10:20:29 +0000
Message-ID: <567133.patch.2c3f99d637b2@nixpkgs.nixlore.dev>
In-Reply-To: <567133@nixpkgs.nixlore.dev>
References: <567133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567133/commits/2c3f99d637b2f9cb3bc4a13e8c62ff29c5316d6e
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sympa/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/sympa/package.nix b/pkgs/by-name/sy/sympa/package.nix
index eee7f173fb12..dac375f0bee4 100644
--- a/pkgs/by-name/sy/sympa/package.nix
+++ b/pkgs/by-name/sy/sympa/package.nix
@@ -122,7 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Open source mailing list manager";
-    homepage = "https://www.sympa.org";
+    homepage = "https://www.sympa.community/sympa/";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       sorki
