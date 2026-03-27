From: "Moritz Andrich" <moritz.rumpf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linkwarden: 2.13.4 -> 2.13.5
Date: Fri, 27 Mar 2026 00:11:54 +0000
Message-ID: <503898.patch.b5182040fdeb@nixpkgs.nixlore.dev>
In-Reply-To: <503898@nixpkgs.nixlore.dev>
References: <503898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503898/commits/b5182040fdeb7eac4296616ac9322d226586555a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updaten the hash unsing "nix-prefetch-github linkwarden linkwarden --rev
v2.13.5"

(cherry picked from commit c44b1cd5894e010d0dc6aa826b1ab3d9a9b1532a)
---
 pkgs/by-name/li/linkwarden/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linkwarden/package.nix b/pkgs/by-name/li/linkwarden/package.nix
index 3d8289cbbec3..bf2ab7a4be65 100644
--- a/pkgs/by-name/li/linkwarden/package.nix
+++ b/pkgs/by-name/li/linkwarden/package.nix
@@ -49,13 +49,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "linkwarden";
-  version = "2.13.4";
+  version = "2.13.5";
 
   src = fetchFromGitHub {
     owner = "linkwarden";
     repo = "linkwarden";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z5yf9EyKoAeSauTst3BT/M/J2jrrTvnlJmJaYB9SIaw=";
+    hash = "sha256-S6MjWXiB3eJLy5V1kQsGD1zzce/trIGUwadDlDxZMiE=";
   };
 
   patches = [
