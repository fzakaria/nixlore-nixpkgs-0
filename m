From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dsda-launcher: 1.5.2 -> 1.5.3
Date: Thu, 03 Dec 2026 12:06:14 +0000
Message-ID: <597042.patch.fb35b046f07c@nixpkgs.nixlore.dev>
In-Reply-To: <597042@nixpkgs.nixlore.dev>
References: <597042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597042/commits/fb35b046f07c05293727630cfa35fde5cede4826
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsda-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ds/dsda-launcher/package.nix b/pkgs/by-name/ds/dsda-launcher/package.nix
index 9e02adf9c43c..54cb2e0c50e6 100644
--- a/pkgs/by-name/ds/dsda-launcher/package.nix
+++ b/pkgs/by-name/ds/dsda-launcher/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "dsda-launcher";
-  version = "1.5.2";
+  version = "1.5.3";
 
   src = fetchFromGitHub {
     owner = "dsda-org";
     repo = "dsda-launcher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lk4MtITvJKh6p3x8KhJl3Yqs4VJjSr2aJTIaGmyABpQ=";
+    hash = "sha256-ixegGYI+KY6asqKDo2T1VbNrhFutlwnhI+dm0geQGDY=";
   };
 
   nativeBuildInputs = [
