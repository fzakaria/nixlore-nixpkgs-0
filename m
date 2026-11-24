From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dpp: 10.1.6 -> 10.1.7
Date: Tue, 24 Nov 2026 02:46:11 +0000
Message-ID: <592390.patch.63a03b0dc7ea@nixpkgs.nixlore.dev>
In-Reply-To: <592390@nixpkgs.nixlore.dev>
References: <592390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592390/commits/63a03b0dc7ea449dbf0f6504a33512a65f221dba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dp/dpp/package.nix b/pkgs/by-name/dp/dpp/package.nix
index e024767a249f..3aa2bf937045 100644
--- a/pkgs/by-name/dp/dpp/package.nix
+++ b/pkgs/by-name/dp/dpp/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "dpp";
-  version = "10.1.6";
+  version = "10.1.7";
 
   src = fetchFromGitHub {
     owner = "brainboxdotcc";
     repo = "DPP";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-hLXRz5z6iluoO34oSrSKiqhaxl2MOOoiBNCBf0QqXlU=";
+    hash = "sha256-0GWp3GfU66WlfA3/eF/JiUIAS+GHOkW0ugLMKfL8s6c=";
   };
 
   nativeBuildInputs = [
