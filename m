From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigen: update homepage
Date: Wed, 11 Nov 2026 09:35:29 +0000
Message-ID: <586636.patch.60c47ed81bc8@nixpkgs.nixlore.dev>
In-Reply-To: <586636@nixpkgs.nixlore.dev>
References: <586636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586636/commits/60c47ed81bc891329248e4d87d8cfc80749f0021
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/antigen/package.nix b/pkgs/by-name/an/antigen/package.nix
index 4082d2a20e65..9f0fdde85c31 100644
--- a/pkgs/by-name/an/antigen/package.nix
+++ b/pkgs/by-name/an/antigen/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Plugin manager for zsh";
-    homepage = "https://antigen.sharats.me/";
+    homepage = "https://github.com/zsh-users/antigen";
     license = lib.licenses.mit;
   };
 })
