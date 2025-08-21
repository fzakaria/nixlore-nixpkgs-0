From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/41] Update package.nix
Date: Thu, 21 Aug 2025 11:31:17 +0000
Message-ID: <435551.patch.624509470934@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/62450947093479309140936e7abb035182927c1f
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-back-gcc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnustep-back-gcc/package.nix b/pkgs/by-name/gn/gnustep-back-gcc/package.nix
index b9bcbeae432a..ba82829bb432 100644
--- a/pkgs/by-name/gn/gnustep-back-gcc/package.nix
+++ b/pkgs/by-name/gn/gnustep-back-gcc/package.nix
@@ -14,7 +14,7 @@
 }:
 
 gobjcStdenv.mkDerivation (finalAttrs: {
-  inherit (gnustep-back) version src nativeBuildInputs buildInputs meta;
+  inherit (gnustep-back) version src nativeBuildInputs buildInputs;
   pname = "gnustep-back-gcc";
 
   propagatedBuildInputs = [ gnustep-gui-gcc ];
