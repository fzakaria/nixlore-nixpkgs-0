From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] np2kai: Remove OPNA2608 from meta.maintainers
Date: Fri, 25 Sep 2026 11:09:32 +0000
Message-ID: <566812.patch.cf87de9290d8@nixpkgs.nixlore.dev>
In-Reply-To: <566812@nixpkgs.nixlore.dev>
References: <566812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566812/commits/cf87de9290d8fa947621c1ef80c2334baadb3ca1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I no longer trust the upstream maintainer, so I will no longer look after this.

(cherry picked from commit 2c4166100d0fc26d9159693dff6691f8e625e8ff)
---
 pkgs/by-name/np/np2kai/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/np/np2kai/package.nix b/pkgs/by-name/np/np2kai/package.nix
index 3245c09ad3fb..e7b64870179d 100644
--- a/pkgs/by-name/np/np2kai/package.nix
+++ b/pkgs/by-name/np/np2kai/package.nix
@@ -122,7 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "PC-9801 series emulator";
     homepage = "https://github.com/AZO234/NP2kai";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ OPNA2608 ];
+    maintainers = [ ];
     mainProgram = "${if enableX11 then "x" else "sdl"}np21kai";
     platforms = lib.platforms.x86;
   };
