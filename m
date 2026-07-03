From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.skanpage: enable all tesseract languages by default
Date: Fri, 03 Jul 2026 11:04:04 +0000
Message-ID: <538089.patch.4843e5394cf7@nixpkgs.nixlore.dev>
In-Reply-To: <538089@nixpkgs.nixlore.dev>
References: <538089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538089/commits/4843e5394cf7ea377cfbaea163f3275e06a73489
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables all languages by default and is also the default for tesseract5
---
 pkgs/kde/gear/skanpage/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/kde/gear/skanpage/default.nix b/pkgs/kde/gear/skanpage/default.nix
index 4c9e10422098..8e1ffab3fefb 100644
--- a/pkgs/kde/gear/skanpage/default.nix
+++ b/pkgs/kde/gear/skanpage/default.nix
@@ -1,7 +1,7 @@
 {
   mkKdeDerivation,
   qtwebengine,
-  tesseractLanguages ? [ ],
+  tesseractLanguages ? null,
   tesseract5,
   leptonica,
 }:
