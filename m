From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/64] bluetuith: remove me from maintainers
Date: Mon, 23 Mar 2026 19:33:00 +0000
Message-ID: <502781.patch.aa433a227afa@nixpkgs.nixlore.dev>
In-Reply-To: <502781@nixpkgs.nixlore.dev>
References: <502781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502781/commits/aa433a227afab49e96e2d6ff85cb84979412e869
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluetuith/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/bl/bluetuith/package.nix b/pkgs/by-name/bl/bluetuith/package.nix
index f1650b8b90b8..3443eb54e384 100644
--- a/pkgs/by-name/bl/bluetuith/package.nix
+++ b/pkgs/by-name/bl/bluetuith/package.nix
@@ -44,7 +44,6 @@ buildGoModule (finalAttrs: {
     platforms = lib.platforms.linux;
     mainProgram = "bluetuith";
     maintainers = with lib.maintainers; [
-      pyrox0
       katexochen
     ];
   };
