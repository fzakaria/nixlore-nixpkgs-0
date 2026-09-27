From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elementary-xfce-icon-theme: 0.22 -> 0.23
Date: Sun, 27 Sep 2026 14:49:14 +0000
Message-ID: <567526.patch.8afd4234db17@nixpkgs.nixlore.dev>
In-Reply-To: <567526@nixpkgs.nixlore.dev>
References: <567526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567526/commits/8afd4234db17f82ae332b662eb4404aeb43c6565
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elementary-xfce-icon-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/elementary-xfce-icon-theme/package.nix b/pkgs/by-name/el/elementary-xfce-icon-theme/package.nix
index 01a77c7e19a0..9aea2912646e 100644
--- a/pkgs/by-name/el/elementary-xfce-icon-theme/package.nix
+++ b/pkgs/by-name/el/elementary-xfce-icon-theme/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "elementary-xfce-icon-theme";
-  version = "0.22";
+  version = "0.23";
 
   src = fetchFromGitHub {
     owner = "shimmerproject";
     repo = "elementary-xfce";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-snNh6883YUmzU1OG8jLf41/0NrEzfwFikyVtX1JeNdw=";
+    hash = "sha256-tEU2gDKjFx/BC3fzaaP5gtG30dQn9zpzbQpI8ISvYQI=";
   };
 
   nativeBuildInputs = [
