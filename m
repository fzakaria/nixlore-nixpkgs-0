From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gostatic: add kamadorueda to maintainers
Date: Sun, 08 Nov 2026 09:13:36 +0000
Message-ID: <584875.patch.66cec0774880@nixpkgs.nixlore.dev>
In-Reply-To: <584875@nixpkgs.nixlore.dev>
References: <584875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584875/commits/66cec07748807cfa3426fc51a20fb903525e2301
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/go/gostatic/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gostatic/package.nix b/pkgs/by-name/go/gostatic/package.nix
index 0f86fcf0832f..be9ed51d3871 100644
--- a/pkgs/by-name/go/gostatic/package.nix
+++ b/pkgs/by-name/go/gostatic/package.nix
@@ -30,7 +30,7 @@ buildGoModule (finalAttrs: {
     description = "Fast static site generator";
     homepage = "https://github.com/sansolovyov/gostatic";
     license = lib.licenses.isc;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
     mainProgram = "gostatic";
   };
 })
