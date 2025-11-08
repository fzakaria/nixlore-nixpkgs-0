From: "jaysa68" <jaysagarcia@berkeley.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.mkdocs-material: add jaysa68 to maintainers
Date: Sat, 08 Nov 2025 05:55:24 +0000
Message-ID: <459675.patch.77b08002aa8f@nixpkgs.nixlore.dev>
In-Reply-To: <459675@nixpkgs.nixlore.dev>
References: <459675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459675/commits/77b08002aa8fc43163bae985704dd06310015d8b
X-GitHub-Login: jaysa68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mkdocs-material/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mkdocs-material/default.nix b/pkgs/development/python-modules/mkdocs-material/default.nix
index e94f596e43d4..47a5a2d005b5 100644
--- a/pkgs/development/python-modules/mkdocs-material/default.nix
+++ b/pkgs/development/python-modules/mkdocs-material/default.nix
@@ -89,6 +89,9 @@ buildPythonPackage rec {
     downloadPage = "https://github.com/squidfunk/mkdocs-material";
     homepage = "https://squidfunk.github.io/mkdocs-material/";
     license = licenses.mit;
-    maintainers = with maintainers; [ dandellion ];
+    maintainers = with maintainers; [
+      dandellion
+      jaysa68
+    ];
   };
 }
