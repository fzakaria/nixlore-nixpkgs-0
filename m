From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/41] Update package.nix
Date: Thu, 21 Aug 2025 11:31:33 +0000
Message-ID: <435551.patch.7bbfa3275d52@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/7bbfa3275d5285e140cf8a24d22c0b53ba7e3482
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-make-gcc/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnustep-make-gcc/package.nix b/pkgs/by-name/gn/gnustep-make-gcc/package.nix
index e17fe0d4d86a..6320cec7332d 100644
--- a/pkgs/by-name/gn/gnustep-make-gcc/package.nix
+++ b/pkgs/by-name/gn/gnustep-make-gcc/package.nix
@@ -11,8 +11,6 @@ gobjcStdenv.mkDerivation (finalAttrs: {
   inherit (gnustep-make) version src configureFlags preConfigure makeFlags propagatedBuildInputs patches setupHook;
   pname = "gnustep-make-gcc";
 
-  propagatedBuildInputs = [ which ];
-
   meta = {
     changelog = "https://github.com/gnustep/tools-make/releases/tag/make-${
       builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
