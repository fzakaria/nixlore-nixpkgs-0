From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] azahar: add iedame to maintainers
Date: Sun, 29 Nov 2026 02:05:58 +0000
Message-ID: <594842.patch.ae8288dfdb9e@nixpkgs.nixlore.dev>
In-Reply-To: <594842@nixpkgs.nixlore.dev>
References: <594842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594842/commits/ae8288dfdb9e4dd63eb997537288d72f00cfd63a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/az/azahar/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
index d4f69e33da4f..9c8dd6233a29 100644
--- a/pkgs/by-name/az/azahar/package.nix
+++ b/pkgs/by-name/az/azahar/package.nix
@@ -221,7 +221,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open-source 3DS emulator project based on Citra";
     homepage = "https://github.com/azahar-emu/azahar";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ marcin-serwin ];
+    maintainers = with lib.maintainers; [
+      iedame
+      marcin-serwin
+    ];
     mainProgram = "azahar";
     platforms = with lib.platforms; linux ++ darwin;
   };
