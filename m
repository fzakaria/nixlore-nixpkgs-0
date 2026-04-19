From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] static-web-server: add progrm_jarvis to maintainers
Date: Sun, 19 Apr 2026 15:43:12 +0000
Message-ID: <511468.patch.7ef25900f24f@nixpkgs.nixlore.dev>
In-Reply-To: <511468@nixpkgs.nixlore.dev>
References: <511468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511468/commits/7ef25900f24fe84367c071f325c6480db38b4755
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 39b9194723f5161ff824d3d509ea7838e4720de8)
---
 pkgs/by-name/st/static-web-server/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/static-web-server/package.nix b/pkgs/by-name/st/static-web-server/package.nix
index 7b08734fbdf2..a266759aa985 100644
--- a/pkgs/by-name/st/static-web-server/package.nix
+++ b/pkgs/by-name/st/static-web-server/package.nix
@@ -47,6 +47,7 @@ rustPlatform.buildRustPackage rec {
     ];
     maintainers = with lib.maintainers; [
       misilelab
+      progrm_jarvis
     ];
     mainProgram = "static-web-server";
   };
