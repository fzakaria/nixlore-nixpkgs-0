From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bear: 4.2.3 -> 4.2.4
Date: Mon, 02 Nov 2026 15:18:09 +0000
Message-ID: <582277.patch.566f85416b88@nixpkgs.nixlore.dev>
In-Reply-To: <582277@nixpkgs.nixlore.dev>
References: <582277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582277/commits/566f85416b882708a1d50714d1d521dfc1b7f9fb
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 pkgs/by-name/be/bear/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/bear/package.nix b/pkgs/by-name/be/bear/package.nix
index 2852c1666fd6..eb721a44d1ef 100644
--- a/pkgs/by-name/be/bear/package.nix
+++ b/pkgs/by-name/be/bear/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bear";
-  version = "4.2.3";
+  version = "4.2.4";
 
   src = fetchFromGitHub {
     owner = "rizsotto";
     repo = "bear";
     rev = finalAttrs.version;
-    hash = "sha256-W0t4UfTytoIXQ39LjHvA9U5owZJMsZNQd+fZ21DvsIg=";
+    hash = "sha256-5aiJHO9O7PMDtUpajRrpod5qDiMQPC5zhWxzXgeKb3g=";
   };
 
-  cargoHash = "sha256-ckWcNHR8D1FUWCFiP1SHdCzsDWppBbuZ/YG0hRj3F+4=";
+  cargoHash = "sha256-nV+exH84tvHOUmzxytAK/rINNKc0u7tBONPVAJRphZo=";
 
   nativeBuildInputs = [
     installShellFiles
