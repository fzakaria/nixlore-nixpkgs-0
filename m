From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcftools: 1.24 -> 1.25
Date: Thu, 05 Nov 2026 23:12:10 +0000
Message-ID: <583814.patch.fc386c041cf8@nixpkgs.nixlore.dev>
In-Reply-To: <583814@nixpkgs.nixlore.dev>
References: <583814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583814/commits/fc386c041cf800b8f2fc218cc06d181433e9b164
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bcftools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bc/bcftools/package.nix b/pkgs/by-name/bc/bcftools/package.nix
index c6385aea7150..ec7921f781ec 100644
--- a/pkgs/by-name/bc/bcftools/package.nix
+++ b/pkgs/by-name/bc/bcftools/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bcftools";
-  version = "1.24";
+  version = "1.25";
 
   src = fetchFromGitHub {
     owner = "samtools";
     repo = "bcftools";
     tag = finalAttrs.version;
-    hash = "sha256-ZwlrnfCUwrBpS1CfwPtw1To94ygbK4qoGeiuhkDPm2Q=";
+    hash = "sha256-ZBYolu3EQww9+LyY/5GxdscMlHroCgQM9jVHJCyyU5o=";
   };
 
   nativeBuildInputs = [
