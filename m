From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/43] alt-tab-macos: adopt by eclairevoyant
Date: Thu, 26 Nov 2026 08:14:51 +0000
Message-ID: <593487.patch.e2c0ebc35c49@nixpkgs.nixlore.dev>
In-Reply-To: <593487@nixpkgs.nixlore.dev>
References: <593487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593487/commits/e2c0ebc35c49587fcf2839f783c78117a1dd84a4
X-GitHub-Login: MashyBasker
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
