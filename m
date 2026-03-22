From: "Sim-hu" <gisa0142@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigen: fix broken homepage link
Date: Sun, 22 Mar 2026 11:34:33 +0000
Message-ID: <502179.patch.4ff338c21cbf@nixpkgs.nixlore.dev>
In-Reply-To: <502179@nixpkgs.nixlore.dev>
References: <502179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502179/commits/4ff338c21cbfad515ca789f00be2c6c31d8eaa8e
X-GitHub-Login: Sim-hu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous homepage at antigen.sharats.me has an expired SSL
certificate. Updated to point to the GitHub repository instead.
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
