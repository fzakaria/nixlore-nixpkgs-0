From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stumpwm: switch from rev to tag
Date: Sat, 09 May 2026 13:38:06 +0000
Message-ID: <518398.patch.9c3cafeebcff@nixpkgs.nixlore.dev>
In-Reply-To: <518398@nixpkgs.nixlore.dev>
References: <518398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518398/commits/9c3cafeebcff186b776f81b650b9094bc9059ca4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stumpwm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stumpwm/package.nix b/pkgs/by-name/st/stumpwm/package.nix
index 6a2a56f9db0a..7a51145dffad 100644
--- a/pkgs/by-name/st/stumpwm/package.nix
+++ b/pkgs/by-name/st/stumpwm/package.nix
@@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "stumpwm";
     repo = "stumpwm";
-    rev = "${finalAttrs.version}";
+    tag = "${finalAttrs.version}";
     hash = "sha256-Ba2HcAmNcZvnqU0jpLTxsBe8L+4aHbO/oM4Bp/IYEC0=";
   };
 
