From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grammalecte: update src.url
Date: Mon, 22 Dec 2025 15:30:43 +0000
Message-ID: <473326.patch.ae28aeba3946@nixpkgs.nixlore.dev>
In-Reply-To: <473326@nixpkgs.nixlore.dev>
References: <473326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473326/commits/ae28aeba3946b952ae1fd263cbe2d0e6238833e8
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grammalecte/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/grammalecte/default.nix b/pkgs/development/python-modules/grammalecte/default.nix
index 5167b6112731..fab33cbcb3ef 100644
--- a/pkgs/development/python-modules/grammalecte/default.nix
+++ b/pkgs/development/python-modules/grammalecte/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   format = "setuptools";
 
   src = fetchurl {
-    url = "https://grammalecte.net/grammalecte/zip/Grammalecte-fr-v${version}.zip";
+    url = "https://grammalecte.net/zip/Grammalecte-fr-v${version}.zip";
     sha256 = "076jv3ywdgqqzg92bfbagc7ypy08xjq5zn4vgna6j9350fkfqhzn";
   };
 
