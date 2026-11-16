From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kcp: adopt
Date: Mon, 16 Nov 2026 22:26:54 +0000
Message-ID: <589207.patch.c0d09ef40c55@nixpkgs.nixlore.dev>
In-Reply-To: <589207@nixpkgs.nixlore.dev>
References: <589207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589207/commits/c0d09ef40c55497361f6230b08dfa3ea5c912f67
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kc/kcp/package.nix b/pkgs/by-name/kc/kcp/package.nix
index 1ce16c31a882..d679c3f47d11 100644
--- a/pkgs/by-name/kc/kcp/package.nix
+++ b/pkgs/by-name/kc/kcp/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/skywind3000/kcp";
     changelog = "https://github.com/skywind3000/kcp/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ samirbgno ];
     platforms = lib.platforms.all;
   };
 })
