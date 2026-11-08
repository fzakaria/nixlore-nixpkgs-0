From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] river-channel: add evanwporter as maintainer
Date: Sun, 08 Nov 2026 15:35:35 +0000
Message-ID: <584978.patch.21363972e3d8@nixpkgs.nixlore.dev>
In-Reply-To: <584978@nixpkgs.nixlore.dev>
References: <584978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584978/commits/21363972e3d850480200d6cc4c50ada7a9f5bb58
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-channel/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ri/river-channel/package.nix b/pkgs/by-name/ri/river-channel/package.nix
index 88f7361d90ca..403ec37eac10 100644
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
