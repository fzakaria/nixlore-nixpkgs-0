From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] office-code-pro: update src and homepage to not 404
Date: Sun, 21 Dec 2025 00:43:14 +0000
Message-ID: <472844.patch.a931dacb7b17@nixpkgs.nixlore.dev>
In-Reply-To: <472844@nixpkgs.nixlore.dev>
References: <472844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472844/commits/a931dacb7b1731bfc1638a2be7e9fa62869f3ed9
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/of/office-code-pro/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/of/office-code-pro/package.nix b/pkgs/by-name/of/office-code-pro/package.nix
index 0d4ab3f6b17f..eb5459b0ca8a 100644
--- a/pkgs/by-name/of/office-code-pro/package.nix
+++ b/pkgs/by-name/of/office-code-pro/package.nix
@@ -9,7 +9,7 @@ stdenvNoCC.mkDerivation rec {
   version = "1.004";
 
   src = fetchFromGitHub {
-    owner = "nathco";
+    owner = "phooky";
     repo = "Office-Code-Pro";
     rev = version;
     hash = "sha256-qzKTXYswkithZUJT0a3IifCq4RJFeKciZAPhYr2U1X4=";
@@ -32,7 +32,7 @@ stdenvNoCC.mkDerivation rec {
       Incorporated. The customizations were made specifically for text editors
       and coding environments, but are still very usable in other applications.
     '';
-    homepage = "https://github.com/nathco/Office-Code-Pro";
+    homepage = "https://github.com/phooky/Office-Code-Pro";
     license = lib.licenses.ofl;
     maintainers = [ ];
   };
