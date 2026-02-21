From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawio-headless: drop maintainership
Date: Sat, 21 Feb 2026 14:29:43 +0000
Message-ID: <492792.patch.5e3399f85ff0@nixpkgs.nixlore.dev>
In-Reply-To: <492792@nixpkgs.nixlore.dev>
References: <492792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492792/commits/5e3399f85ff0d0040a0731d945151a7e6c0e13ca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't used this since drawio went non-free.

(cherry picked from commit e1fb0b8d248cadbc45d270351c465002e6bf023f)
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
