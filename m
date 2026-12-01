From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] x16.rom: unbreak on darwin
Date: Tue, 01 Dec 2026 14:04:16 +0000
Message-ID: <596122.patch.7ed263b52f04@nixpkgs.nixlore.dev>
In-Reply-To: <596122@nixpkgs.nixlore.dev>
References: <596122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596122/commits/7ed263b52f047a54bb02f6b761e29b4b4ad6735e
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/x1/x16/rom.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/x1/x16/rom.nix b/pkgs/by-name/x1/x16/rom.nix
index e3a80a6daf62..6ef22105f05d 100644
--- a/pkgs/by-name/x1/x16/rom.nix
+++ b/pkgs/by-name/x1/x16/rom.nix
@@ -58,6 +58,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ pluiedev ];
     inherit (cc65.meta) platforms;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
