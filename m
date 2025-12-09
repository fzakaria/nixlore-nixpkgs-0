From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] argc: add progrm_jarvis to maintainers
Date: Tue, 09 Dec 2025 02:31:41 +0000
Message-ID: <469152.patch.e94c640615e0@nixpkgs.nixlore.dev>
In-Reply-To: <469152@nixpkgs.nixlore.dev>
References: <469152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469152/commits/e94c640615e011c1ac3a6fb5ce8c37ea2e1d66d2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9f992822cb799db9e0315728d7b00448477a3bec)
---
 pkgs/by-name/ar/argc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
index 40e50b6b8176..2a5b0cf715ad 100644
--- a/pkgs/by-name/ar/argc/package.nix
+++ b/pkgs/by-name/ar/argc/package.nix
@@ -69,6 +69,6 @@ rustPlatform.buildRustPackage rec {
       # or
       asl20
     ];
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.progrm_jarvis ];
   };
 }
