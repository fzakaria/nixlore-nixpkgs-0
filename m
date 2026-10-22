From: "EnovaMaker" <enovamaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dsvpn: add enovamaker as maintainer
Date: Thu, 22 Oct 2026 11:54:41 +0000
Message-ID: <577328.patch.f669a76366b5@nixpkgs.nixlore.dev>
In-Reply-To: <577328@nixpkgs.nixlore.dev>
References: <577328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577328/commits/f669a76366b5a3442174d43d46e72f003b7a54a5
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dsvpn has maintainers = [ ] on master. I'm adopting it.

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/ds/dsvpn/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ds/dsvpn/package.nix b/pkgs/by-name/ds/dsvpn/package.nix
index 497d4a1c8360..ca8f70192b3d 100644
--- a/pkgs/by-name/ds/dsvpn/package.nix
+++ b/pkgs/by-name/ds/dsvpn/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Dead Simple VPN";
     homepage = "https://github.com/jedisct1/dsvpn";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ enovamaker ];
     platforms = lib.platforms.unix;
     mainProgram = "dsvpn";
   };
