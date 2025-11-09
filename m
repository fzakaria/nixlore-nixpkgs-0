From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ox: remove kachick from maintainers
Date: Sun, 09 Nov 2025 05:21:25 +0000
Message-ID: <459968.patch.6ef8723d29eb@nixpkgs.nixlore.dev>
In-Reply-To: <459968@nixpkgs.nixlore.dev>
References: <459968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459968/commits/6ef8723d29ebd80d79477f619f164d2db6c651d0
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/ox/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ox/ox/package.nix b/pkgs/by-name/ox/ox/package.nix
index 25faedde1b69..d9252d2d35a0 100644
--- a/pkgs/by-name/ox/ox/package.nix
+++ b/pkgs/by-name/ox/ox/package.nix
@@ -37,7 +37,6 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
       moni
-      kachick
     ];
     mainProgram = "ox";
   };
