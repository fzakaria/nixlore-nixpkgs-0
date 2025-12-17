From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] nix-bisect: remove hexa from maintainers
Date: Wed, 17 Dec 2025 14:48:30 +0000
Message-ID: <471686.patch.ed21c3ebcd9b@nixpkgs.nixlore.dev>
In-Reply-To: <471686@nixpkgs.nixlore.dev>
References: <471686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471686/commits/ed21c3ebcd9b451a45469a53836bc0812488a6dc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-bisect/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-bisect/package.nix b/pkgs/by-name/ni/nix-bisect/package.nix
index 150fa7e1a9ec..d05997d30c46 100644
--- a/pkgs/by-name/ni/nix-bisect/package.nix
+++ b/pkgs/by-name/ni/nix-bisect/package.nix
@@ -35,6 +35,5 @@ python3.pkgs.buildPythonApplication {
     description = "Bisect nix builds";
     homepage = "https://github.com/timokau/nix-bisect";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ hexa ];
   };
 }
