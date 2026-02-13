From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rumno: 0.1.1 -> 0.1.2
Date: Fri, 13 Feb 2026 07:32:08 +0000
Message-ID: <490033.patch.8967da4e1328@nixpkgs.nixlore.dev>
In-Reply-To: <490033@nixpkgs.nixlore.dev>
References: <490033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490033/commits/8967da4e13283998d084fc80bf0ea7017246f9ec
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rumno/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rumno/package.nix b/pkgs/by-name/ru/rumno/package.nix
index 803833986e51..50d9e7b0f07f 100644
--- a/pkgs/by-name/ru/rumno/package.nix
+++ b/pkgs/by-name/ru/rumno/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rumno";
-  version = "0.1.1";
+  version = "0.1.2";
 
   src = fetchFromGitLab {
     owner = "ivanmalison";
     repo = "rumno";
     rev = "v${version}";
-    hash = "sha256-rwbZonmwoiVSQ5zHxHeJfdd5fb1zTZ638E841P1IoEA=";
+    hash = "sha256-uA7ny6m4g8+If7AGhSOonn97F/bJfW2NB9b8xIp5qaU=";
   };
 
-  cargoHash = "sha256-9O96f1CtS8KAZu9S7FJmMWrZW7LfTAvfPqehzj/Y5jE=";
+  cargoHash = "sha256-o5KdjDxXfIQJkPsRgL13tcew53/iXKTNGrOVHA1prUA=";
 
   nativeBuildInputs = [
     pkg-config
