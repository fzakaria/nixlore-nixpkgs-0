From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] telemt: set meta.platforms to linux
Date: Thu, 14 May 2026 04:00:18 +0000
Message-ID: <519998.patch.5e60dab3d83e@nixpkgs.nixlore.dev>
In-Reply-To: <519998@nixpkgs.nixlore.dev>
References: <519998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519998/commits/5e60dab3d83e80f3512336720437edb45d24861e
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telemt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/te/telemt/package.nix b/pkgs/by-name/te/telemt/package.nix
index 368b2f7e8e91..8930a708170e 100644
--- a/pkgs/by-name/te/telemt/package.nix
+++ b/pkgs/by-name/te/telemt/package.nix
@@ -28,5 +28,6 @@ rustPlatform.buildRustPackage rec {
     description = "MTProxy for Telegram on Rust + Tokio";
     homepage = "https://github.com/telemt/telemt";
     maintainers = with lib.maintainers; [ r4v3n6101 ];
+    platforms = lib.platforms.linux;
   };
 }
