From: "Alexander Ben Nasrallah" <me@abn.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lispPackages.cl-gtk4: Update to current master
Date: Fri, 26 Jun 2026 10:00:48 +0000
Message-ID: <535571.patch.c91ec7f06e06@nixpkgs.nixlore.dev>
In-Reply-To: <535571@nixpkgs.nixlore.dev>
References: <535571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535571/commits/c91ec7f06e068969bdd63059cfac22fafb65c0ae
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 560e80f954dc..9f846182b288 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -318,8 +318,8 @@ let
         src = pkgs.fetchFromGitHub {
           owner = "bohonghuang";
           repo = "cl-gtk4";
-          rev = "ff60e3495cdbba5c09d0bb8aa49f3184cc060c8e";
-          hash = "sha256-06cyPf+5z+GE3YvZEJ67kC281nkwRz/hoaykTISsni0=";
+          rev = "b3e69daf2f96e69881b053046bbe8544a54e087f";
+          hash = "sha256-9bRxxc3LtDR7gE0jorsrguRYaIq2InVOys27W7Im050=";
         };
         lispLibs = with self; [
           cl-gobject-introspection-wrapper
