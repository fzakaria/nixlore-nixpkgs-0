From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itgmaniaPackages.arrowcloud-theme: 20260525 -> 20260901.2
Date: Thu, 03 Sep 2026 21:55:25 +0000
Message-ID: <559664.patch.b4e6386eaa75@nixpkgs.nixlore.dev>
In-Reply-To: <559664@nixpkgs.nixlore.dev>
References: <559664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559664/commits/b4e6386eaa75f27b68daddff14071075b9d57f63
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itgmania/themes/arrowcloud-theme.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/it/itgmania/themes/arrowcloud-theme.nix b/pkgs/by-name/it/itgmania/themes/arrowcloud-theme.nix
index ef98195f0265..9b3780f81a44 100644
--- a/pkgs/by-name/it/itgmania/themes/arrowcloud-theme.nix
+++ b/pkgs/by-name/it/itgmania/themes/arrowcloud-theme.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "arrowcloud-theme";
-  version = "20260525";
+  version = "20260901.2";
 
   src = fetchFromGitHub {
     owner = "Arrow-Cloud";
     repo = "theme";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HrvDJ5bxVDge6SvUjFwBjy15H9sUHeKiwCX9biPw338=";
+    hash = "sha256-In+XfEHlq5UOJgaSxhosALcJ7lqnLnTf/7yevyMNOPY=";
   };
 
   postInstall = ''
