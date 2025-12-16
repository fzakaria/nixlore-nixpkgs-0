From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/50] python3Packages.pyrevolve: fix hash mismatch error
Date: Tue, 16 Dec 2025 02:20:19 +0000
Message-ID: <471221.patch.de501926ac7a@nixpkgs.nixlore.dev>
In-Reply-To: <471221@nixpkgs.nixlore.dev>
References: <471221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471221/commits/de501926ac7a7400d16a170d28cf8b77d5e4cb98
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrevolve/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyrevolve/default.nix b/pkgs/development/python-modules/pyrevolve/default.nix
index c65e9f79718a..ef5ecbdd5239 100644
--- a/pkgs/development/python-modules/pyrevolve/default.nix
+++ b/pkgs/development/python-modules/pyrevolve/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "devitocodes";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-jjiFOlxXjaa4L4IEtojeeS0jx4GsftAeIGBpJLhUcY4=";
+    hash = "sha256-gFYT/kQDWSjY1V+uqMPif5II2XG0LmBKujp06vljVF8=";
   };
 
   postPatch = ''
