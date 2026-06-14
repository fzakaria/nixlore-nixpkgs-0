From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autologin: update homepage
Date: Sun, 14 Jun 2026 16:04:24 +0000
Message-ID: <531704.patch.031be8db4a82@nixpkgs.nixlore.dev>
In-Reply-To: <531704@nixpkgs.nixlore.dev>
References: <531704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531704/commits/031be8db4a82e8bf56d49988a2df049188f29b9a
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autologin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/autologin/package.nix b/pkgs/by-name/au/autologin/package.nix
index fb7033aab148..65fa96a4b7a5 100644
--- a/pkgs/by-name/au/autologin/package.nix
+++ b/pkgs/by-name/au/autologin/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Run a command inside of a new PAM user session";
-    homepage = "https://sr.ht/~kennylevinsen/autologin";
+    homepage = "https://git.sr.ht/~kennylevinsen/autologin";
     changelog = "https://git.sr.ht/~kennylevinsen/autologin/refs/${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
