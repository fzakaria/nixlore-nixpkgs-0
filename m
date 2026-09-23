From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udpt: fix license
Date: Wed, 23 Sep 2026 12:28:16 +0000
Message-ID: <566174.patch.d6347dc8107c@nixpkgs.nixlore.dev>
In-Reply-To: <566174@nixpkgs.nixlore.dev>
References: <566174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566174/commits/d6347dc8107ce61e3a4242acae32a0991da264e6
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/ud/udpt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ud/udpt/package.nix b/pkgs/by-name/ud/udpt/package.nix
index d3788217cb21..3f72537991c2 100644
--- a/pkgs/by-name/ud/udpt/package.nix
+++ b/pkgs/by-name/ud/udpt/package.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Lightweight UDP torrent tracker";
     homepage = "https://naim94a.github.io/udpt";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.mit;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ makefu ];
     mainProgram = "udpt-rs";
