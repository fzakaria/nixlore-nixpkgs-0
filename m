From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fahclient: drop zimbatm, add GaetanLepage
Date: Wed, 12 Nov 2025 16:29:56 +0000
Message-ID: <460977.patch.65915c725ae7@nixpkgs.nixlore.dev>
In-Reply-To: <460977@nixpkgs.nixlore.dev>
References: <460977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460977/commits/65915c725ae7ae724d6d09a148dd5d19b970e45a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fahclient/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fahclient/package.nix b/pkgs/by-name/fa/fahclient/package.nix
index a960dc29b95c..a4bb29661727 100644
--- a/pkgs/by-name/fa/fahclient/package.nix
+++ b/pkgs/by-name/fa/fahclient/package.nix
@@ -98,7 +98,7 @@ buildFHSEnv {
     homepage = "https://foldingathome.org/";
     license = lib.licenses.gpl3;
     mainProgram = "fah-client";
-    maintainers = [ lib.maintainers.zimbatm ];
+    maintainers = [ lib.maintainers.GaetanLepage ];
     platforms = [ "x86_64-linux" ];
   };
 }
