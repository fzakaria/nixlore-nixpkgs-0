From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwmenu: 0.3.0 -> 0.4.0
Date: Sun, 01 Mar 2026 02:23:56 +0000
Message-ID: <495397.patch.4dcd271b214b@nixpkgs.nixlore.dev>
In-Reply-To: <495397@nixpkgs.nixlore.dev>
References: <495397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495397/commits/4dcd271b214b7a3f1d596e1b1c96fc7021a06fe8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pw/pwmenu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pw/pwmenu/package.nix b/pkgs/by-name/pw/pwmenu/package.nix
index c0e2753d63e1..916c0d0cb583 100644
--- a/pkgs/by-name/pw/pwmenu/package.nix
+++ b/pkgs/by-name/pw/pwmenu/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pwmenu";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "e-tho";
     repo = "pwmenu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q02kOMC6oQ3fNyDWW9ztLgMs3wR4cA53/wmkbecTr/o=";
+    hash = "sha256-aaYXW9QX8JKk1Zk3wk3g4YGjP7DplQKqEzx7YC8w+Ts=";
   };
 
-  cargoHash = "sha256-jX4D4Xv2WYTcWnYO2cNsu7L9ppIw//Tkxl+Y7tflk+A=";
+  cargoHash = "sha256-EMrGub0Dwxmky9c2W3pZKTaGvLbIHy44HejKuuL+PrE=";
 
   nativeBuildInputs = [
     pkg-config
