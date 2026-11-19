From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hqplayer-desktop: mark broken
Date: Thu, 19 Nov 2026 00:51:24 +0000
Message-ID: <590182.patch.121af12847a3@nixpkgs.nixlore.dev>
In-Reply-To: <590182@nixpkgs.nixlore.dev>
References: <590182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590182/commits/121af12847a397cb8bad7aabc27a4bdc7968a3ea
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hq/hqplayer-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hq/hqplayer-desktop/package.nix b/pkgs/by-name/hq/hqplayer-desktop/package.nix
index c1a5650dbad0..4bfa2d8e0909 100644
--- a/pkgs/by-name/hq/hqplayer-desktop/package.nix
+++ b/pkgs/by-name/hq/hqplayer-desktop/package.nix
@@ -48,6 +48,7 @@ stdenvNoCC.mkDerivation (
     src = with stdenvNoCC.hostPlatform; srcs.${system} or (throw "Unsupported system: ${system}");
 
     meta = {
+      broken = true; # src 404s
       homepage = "https://www.signalyst.com";
       description = "High-end upsampling multichannel software HD-audio player";
       license = lib.licenses.unfree;
