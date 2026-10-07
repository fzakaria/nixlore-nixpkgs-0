From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papilo: fix license
Date: Wed, 07 Oct 2026 16:09:31 +0000
Message-ID: <571392.patch.6315b354ce16@nixpkgs.nixlore.dev>
In-Reply-To: <571392@nixpkgs.nixlore.dev>
References: <571392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571392/commits/6315b354ce16ad4c392739334de076c5753018e4
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/pa/papilo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/papilo/package.nix b/pkgs/by-name/pa/papilo/package.nix
index 05dc6541e9cb..fa41728b16c0 100644
--- a/pkgs/by-name/pa/papilo/package.nix
+++ b/pkgs/by-name/pa/papilo/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://scipopt.org/";
     description = "Parallel Presolve for Integer and Linear Optimization";
-    license = lib.licenses.lgpl3Plus;
+    license = lib.licenses.asl20;
     mainProgram = "papilo";
     maintainers = [ ];
     platforms = lib.platforms.unix;
