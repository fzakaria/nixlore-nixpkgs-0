From: "Jhony Angulo" <leohjaf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fish: drop PATH override in preCheck
Date: Sat, 15 Nov 2025 01:08:59 +0000
Message-ID: <461779.patch.6e211d9ab5a4@nixpkgs.nixlore.dev>
In-Reply-To: <461779@nixpkgs.nixlore.dev>
References: <461779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461779/commits/6e211d9ab5a4219654e872af1675b143fc01d827
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fish/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index 58f5a427b4b4..f8e89c793b34 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -352,7 +352,6 @@ stdenv.mkDerivation (finalAttrs: {
   checkTarget = "fish_run_tests";
   preCheck = ''
     export TERMINFO="${ncurses}/share/terminfo"
-    export PATH=${testPython}/bin:$PATH
   '';
 
   nativeInstallCheckInputs = [
