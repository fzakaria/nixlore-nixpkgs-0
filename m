From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] xh: add defelo as maintainer
Date: Sat, 20 Sep 2025 16:19:40 +0000
Message-ID: <444685.patch.6bf183be4bb9@nixpkgs.nixlore.dev>
In-Reply-To: <444685@nixpkgs.nixlore.dev>
References: <444685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444685/commits/6bf183be4bb99757d6acd8a3d871c935e6bbfb5e
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 73f10046fc138a35e0ea031e882d0715c2cb82a5)
---
 pkgs/by-name/xh/xh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xh/xh/package.nix b/pkgs/by-name/xh/xh/package.nix
index f9f5a21e4005..46ee94ee30b9 100644
--- a/pkgs/by-name/xh/xh/package.nix
+++ b/pkgs/by-name/xh/xh/package.nix
@@ -73,6 +73,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       figsoda
       aaronjheng
+      defelo
     ];
     mainProgram = "xh";
   };
