From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qmplay2: add ProxyVT as maintainer
Date: Sat, 13 Sep 2025 11:11:16 +0000
Message-ID: <442592.patch.911944aa5e05@nixpkgs.nixlore.dev>
In-Reply-To: <442592@nixpkgs.nixlore.dev>
References: <442592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442592/commits/911944aa5e05ed9e3765d9a620f10eef61a86987
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a long-time user of this player who actively tracks its updates, I can help maintain this package.
---
 pkgs/by-name/qm/qmplay2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qm/qmplay2/package.nix b/pkgs/by-name/qm/qmplay2/package.nix
index 5ce404e93cbc..383cd0c4a0ff 100644
--- a/pkgs/by-name/qm/qmplay2/package.nix
+++ b/pkgs/by-name/qm/qmplay2/package.nix
@@ -110,6 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "qmplay2";
     maintainers = with lib.maintainers; [
       kashw2
+      ProxyVT
     ];
     platforms = lib.platforms.linux;
   };
