From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mako: move homepage to github
Date: Sat, 20 Sep 2025 02:12:14 +0000
Message-ID: <444498.patch.53a24b0c9950@nixpkgs.nixlore.dev>
In-Reply-To: <444498@nixpkgs.nixlore.dev>
References: <444498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444498/commits/53a24b0c99506f1314b1c0c7984bcbb9734b9733
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current homepage https://wayland.emersion.fr/mako/ just redirects to the Github at https://github.com/emersion/mako. This redirect is via meta refresh element so you have to wait after page load for it to actually redirect and that makes me sad.
---
 pkgs/by-name/ma/mako/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mako/package.nix b/pkgs/by-name/ma/mako/package.nix
index de44821b8b94..bdc8c3f4e988 100644
--- a/pkgs/by-name/ma/mako/package.nix
+++ b/pkgs/by-name/ma/mako/package.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Lightweight Wayland notification daemon";
-    homepage = "https://wayland.emersion.fr/mako/";
+    homepage = "https://github.com/emersion/mako";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       dywedir
