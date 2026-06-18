From: "penelope zhong" <penelope.zhong@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mnova: add hideyosh1 as maintainer
Date: Thu, 18 Jun 2026 00:31:16 +0000
Message-ID: <532828.patch.604b09ae8f19@nixpkgs.nixlore.dev>
In-Reply-To: <532828@nixpkgs.nixlore.dev>
References: <532828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532828/commits/604b09ae8f197952accac16374c37d5a573fa290
X-GitHub-Login: hideyosh1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mn/mnova/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mn/mnova/package.nix b/pkgs/by-name/mn/mnova/package.nix
index fce762d3c5f4..160ef4a479e6 100644
--- a/pkgs/by-name/mn/mnova/package.nix
+++ b/pkgs/by-name/mn/mnova/package.nix
@@ -125,6 +125,7 @@ stdenv.mkDerivation rec {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
+      hideyosh1
     ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "MestReNova";
