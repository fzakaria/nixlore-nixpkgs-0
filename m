From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mlx: add booxter as maintainer
Date: Thu, 18 Dec 2025 05:14:28 +0000
Message-ID: <471885.patch.249b7236fe59@nixpkgs.nixlore.dev>
In-Reply-To: <471885@nixpkgs.nixlore.dev>
References: <471885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471885/commits/249b7236fe5913af2403e6db45e697e6aea64e85
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlx/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index 496d2cd9afe1..04c857e1cdab 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -142,9 +142,10 @@ let
       license = lib.licenses.mit;
       platforms = [ "aarch64-darwin" ];
       maintainers = with lib.maintainers; [
-        viraptor
         Gabriella439
+        booxter
         cameronyule
+        viraptor
       ];
     };
   };
