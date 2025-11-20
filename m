From: "misilelaboratory" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitleaks: 8.28.0 -> 8.29.1
Date: Thu, 20 Nov 2025 10:58:30 +0000
Message-ID: <463444.patch.77006606efc8@nixpkgs.nixlore.dev>
In-Reply-To: <463444@nixpkgs.nixlore.dev>
References: <463444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463444/commits/77006606efc89eb031ec9bbb37aca28c3cdd0da2
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gitleaks/gitleaks/releases/tag/v8.29.0
https://github.com/gitleaks/gitleaks/releases/tag/v8.29.1

Signed-off-by: misilelaboratory <misileminecord@gmail.com>
---
 pkgs/by-name/gi/gitleaks/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitleaks/package.nix b/pkgs/by-name/gi/gitleaks/package.nix
index 91a32b6de33f..a86dd639533f 100644
--- a/pkgs/by-name/gi/gitleaks/package.nix
+++ b/pkgs/by-name/gi/gitleaks/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule rec {
   pname = "gitleaks";
-  version = "8.28.0";
+  version = "8.29.1";
 
   src = fetchFromGitHub {
     owner = "zricethezav";
     repo = "gitleaks";
     tag = "v${version}";
-    hash = "sha256-smh3Ge278lYVEcs6r1F43daexgjgddy1HKhU5E4CBYM=";
+    hash = "sha256-u0zKX4Hd3t/J/TfUQPT2UOM8ftXlAfirpu75ixCjh9g=";
   };
 
-  vendorHash = "sha256-dd9sHt5t0s4Vff1rOwQY1OC+0FIw0SDt/cwJN+IL5D8=";
+  vendorHash = "sha256-whJtl34dNltH/dk9qWSThcCYXC0x9PzbAUOO97Int+k=";
 
   ldflags = [
     "-s"
