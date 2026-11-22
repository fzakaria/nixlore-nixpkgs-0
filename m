From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] alt-tab-macos: adopt by eclairevoyant
Date: Sun, 22 Nov 2026 01:25:57 +0000
Message-ID: <591551.patch.e2c0ebc35c49@nixpkgs.nixlore.dev>
In-Reply-To: <591551@nixpkgs.nixlore.dev>
References: <591551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591551/commits/e2c0ebc35c49587fcf2839f783c78117a1dd84a4
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alt-tab-macos/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/al/alt-tab-macos/package.nix b/pkgs/by-name/al/alt-tab-macos/package.nix
index 140d60fd1387..75d741e46825 100644
--- a/pkgs/by-name/al/alt-tab-macos/package.nix
+++ b/pkgs/by-name/al/alt-tab-macos/package.nix
@@ -384,6 +384,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "alt-tab";
     maintainers = with lib.maintainers; [
       _4evy
+      eclairevoyant
       emilytrau
       Br1ght0ne
     ];
