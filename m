From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dediprog-sf100: Add Felix Singer as maintainer
Date: Thu, 20 Nov 2025 12:21:23 +0000
Message-ID: <463458.patch.eea7b9adfa0c@nixpkgs.nixlore.dev>
In-Reply-To: <463458@nixpkgs.nixlore.dev>
References: <463458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463458/commits/eea7b9adfa0c32751cbe79ce04af8660f8317806
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/de/dediprog-sf100/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/dediprog-sf100/package.nix b/pkgs/by-name/de/dediprog-sf100/package.nix
index ea9abd8f5be2..300e4ac8b126 100644
--- a/pkgs/by-name/de/dediprog-sf100/package.nix
+++ b/pkgs/by-name/de/dediprog-sf100/package.nix
@@ -47,6 +47,9 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Linux software for DediProg SF100/SF600 programmers";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ thillux ];
+    maintainers = with lib.maintainers; [
+      thillux
+      felixsinger
+    ];
   };
 })
