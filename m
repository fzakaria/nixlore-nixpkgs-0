From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] river-channel: add maintainer evanwporter
Date: Sat, 24 Oct 2026 14:50:05 +0000
Message-ID: <578344.patch.e04d45a6c947@nixpkgs.nixlore.dev>
In-Reply-To: <578344@nixpkgs.nixlore.dev>
References: <578344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578344/commits/e04d45a6c9472e4a7bac0635bda132bafeaa70b1
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-channel/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ri/river-channel/package.nix b/pkgs/by-name/ri/river-channel/package.nix
index 7f5096e0cfe5..cbcda870bb2d 100644
--- a/pkgs/by-name/ri/river-channel/package.nix
+++ b/pkgs/by-name/ri/river-channel/package.nix
@@ -61,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       OulipianSummer
       atemu
+      evanwporter
     ];
     mainProgram = "channel";
   };
