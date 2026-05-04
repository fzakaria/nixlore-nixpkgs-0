From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aesfix: set licenses
Date: Mon, 04 May 2026 09:02:57 +0000
Message-ID: <516389.patch.1765eca5a321@nixpkgs.nixlore.dev>
In-Reply-To: <516389@nixpkgs.nixlore.dev>
References: <516389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516389/commits/1765eca5a3211027441bb70d76d066929600e7c9
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: $src.aesfix/LICENSE
---
 pkgs/by-name/ae/aesfix/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ae/aesfix/package.nix b/pkgs/by-name/ae/aesfix/package.nix
index aede73905fe2..5c0a7dd3b315 100644
--- a/pkgs/by-name/ae/aesfix/package.nix
+++ b/pkgs/by-name/ae/aesfix/package.nix
@@ -24,5 +24,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "aesfix";
     homepage = "https://citp.princeton.edu/our-work/memory/";
     maintainers = with lib.maintainers; [ fedx-sudo ];
+    license = lib.licenses.bsd3;
   };
 })
