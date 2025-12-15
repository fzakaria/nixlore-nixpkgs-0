From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] python3Packages.pandoc-xnos: fix src.repo
Date: Mon, 15 Dec 2025 23:15:30 +0000
Message-ID: <471180.patch.5f2b7160bf97@nixpkgs.nixlore.dev>
In-Reply-To: <471180@nixpkgs.nixlore.dev>
References: <471180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471180/commits/5f2b7160bf97975b0af61f742faf31a842afe6fe
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pandoc-xnos/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pandoc-xnos/default.nix b/pkgs/development/python-modules/pandoc-xnos/default.nix
index 669dc5a873ea..68ee7b3eea26 100644
--- a/pkgs/development/python-modules/pandoc-xnos/default.nix
+++ b/pkgs/development/python-modules/pandoc-xnos/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "tomduck";
-    repo = "pandox-xnos";
+    repo = "pandoc-xnos";
     tag = version;
     hash = "sha256-beiGvN0DS6s8wFjcDKozDuwAM2OApX3lTRaUDRUqLeU=";
   };
