From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/32] edwood: Remove kranzes from maintainers
Date: Thu, 15 Jan 2026 09:09:10 +0000
Message-ID: <480301.patch.446e77e1e429@nixpkgs.nixlore.dev>
In-Reply-To: <480301@nixpkgs.nixlore.dev>
References: <480301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480301/commits/446e77e1e429d1d59ea97ac11e12bbc9f0978aef
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edwood/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/edwood/package.nix b/pkgs/by-name/ed/edwood/package.nix
index f742ab2742e2..69e3b2742f64 100644
--- a/pkgs/by-name/ed/edwood/package.nix
+++ b/pkgs/by-name/ed/edwood/package.nix
@@ -46,7 +46,7 @@ buildGoModule rec {
       mit
       bsd3
     ];
-    maintainers = with lib.maintainers; [ kranzes ];
+    maintainers = [ ];
     mainProgram = "edwood";
   };
 }
