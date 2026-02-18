From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawio-headless: drop maintainership
Date: Wed, 18 Feb 2026 15:17:27 +0000
Message-ID: <491790.patch.e1fb0b8d248c@nixpkgs.nixlore.dev>
In-Reply-To: <491790@nixpkgs.nixlore.dev>
References: <491790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491790/commits/e1fb0b8d248cadbc45d270351c465002e6bf023f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't used this since drawio went non-free.
---
 pkgs/by-name/dr/drawio-headless/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/dr/drawio-headless/package.nix b/pkgs/by-name/dr/drawio-headless/package.nix
index 6fd3ff4a93a5..abe65a51b82f 100644
--- a/pkgs/by-name/dr/drawio-headless/package.nix
+++ b/pkgs/by-name/dr/drawio-headless/package.nix
@@ -38,7 +38,6 @@ writeTextFile {
       directory.
     '';
     maintainers = with lib.maintainers; [
-      qyliss
       tfc
     ];
     mainProgram = "drawio";
