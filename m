From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acme-client: update homepage
Date: Wed, 11 Nov 2026 09:48:43 +0000
Message-ID: <586650.patch.43e54e863eff@nixpkgs.nixlore.dev>
In-Reply-To: <586650@nixpkgs.nixlore.dev>
References: <586650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586650/commits/43e54e863eff33c3979879557f7a0128d52fea50
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acme-client/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ac/acme-client/package.nix b/pkgs/by-name/ac/acme-client/package.nix
index 0e33e0c728b6..973cd66c9e7e 100644
--- a/pkgs/by-name/ac/acme-client/package.nix
+++ b/pkgs/by-name/ac/acme-client/package.nix
@@ -33,7 +33,7 @@ gccStdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Secure ACME/Let's Encrypt client";
-    homepage = "https://git.wolfsden.cz/acme-client-portable";
+    homepage = "https://wolfsden.cz/project/acme-client.html";
     platforms = lib.platforms.unix;
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [
