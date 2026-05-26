From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itgmaniaPackages.arrowcloud-theme: 20260424 -> 20260525
Date: Tue, 26 May 2026 23:36:26 +0000
Message-ID: <524631.patch.058216de29fb@nixpkgs.nixlore.dev>
In-Reply-To: <524631@nixpkgs.nixlore.dev>
References: <524631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524631/commits/058216de29fb7a1f78003cdf0d53fdb79141115d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itgmania/themes/arrowcloud-theme.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/it/itgmania/themes/arrowcloud-theme.nix b/pkgs/by-name/it/itgmania/themes/arrowcloud-theme.nix
index 0ec3c79b09cf..fac8fd86d8e5 100644
--- a/pkgs/by-name/it/itgmania/themes/arrowcloud-theme.nix
+++ b/pkgs/by-name/it/itgmania/themes/arrowcloud-theme.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "arrowcloud-theme";
-  version = "20260424";
+  version = "20260525";
 
   src = fetchFromGitHub {
     owner = "Arrow-Cloud";
     repo = "theme";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Sdl32MARZnPYKN21xoWu8sa6E/lUloMiRrjpWfkXefc=";
+    hash = "sha256-HrvDJ5bxVDge6SvUjFwBjy15H9sUHeKiwCX9biPw338=";
   };
 
   postInstall = ''
