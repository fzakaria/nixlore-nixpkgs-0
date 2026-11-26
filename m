From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/43] alt-tab-macos: set meta.mainDarwinApp
Date: Thu, 26 Nov 2026 08:14:50 +0000
Message-ID: <593487.patch.517d711fb642@nixpkgs.nixlore.dev>
In-Reply-To: <593487@nixpkgs.nixlore.dev>
References: <593487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593487/commits/517d711fb64234d619b8241998d8d54d1fb2306b
X-GitHub-Login: MashyBasker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alt-tab-macos/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/al/alt-tab-macos/package.nix b/pkgs/by-name/al/alt-tab-macos/package.nix
index 080e1b12f4b7..140d60fd1387 100644
--- a/pkgs/by-name/al/alt-tab-macos/package.nix
+++ b/pkgs/by-name/al/alt-tab-macos/package.nix
@@ -380,6 +380,7 @@ stdenv.mkDerivation (finalAttrs: {
       gpl3Plus
       cc-by-40 # ShortcutRecorder
     ];
+    mainDarwinApp = "AltTab.app";
     mainProgram = "alt-tab";
     maintainers = with lib.maintainers; [
       _4evy
