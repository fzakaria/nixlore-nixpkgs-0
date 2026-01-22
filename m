From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] toml2nix: add progrm_jarvis to maintainers
Date: Thu, 22 Jan 2026 18:58:28 +0000
Message-ID: <482777.patch.47c46c4de480@nixpkgs.nixlore.dev>
In-Reply-To: <482777@nixpkgs.nixlore.dev>
References: <482777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482777/commits/47c46c4de480c1e648ab91e4e4f29bd72f0c7250
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bd8adcbc48877a361398e4954039be5a74fac8cd)
---
 pkgs/by-name/to/toml2nix/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/toml2nix/package.nix b/pkgs/by-name/to/toml2nix/package.nix
index 796bee262e08..8623b2391745 100644
--- a/pkgs/by-name/to/toml2nix/package.nix
+++ b/pkgs/by-name/to/toml2nix/package.nix
@@ -27,6 +27,6 @@ rustPlatform.buildRustPackage rec {
       mit # or
       asl20
     ];
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.progrm_jarvis ];
   };
 }
