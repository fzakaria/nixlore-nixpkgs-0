From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bcftools: 1.24 -> 1.25
Date: Wed, 25 Nov 2026 07:59:52 +0000
Message-ID: <592916.patch.3c6144085854@nixpkgs.nixlore.dev>
In-Reply-To: <592916@nixpkgs.nixlore.dev>
References: <592916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592916/commits/3c6144085854e65abd4097769d37c29494d4e581
X-GitHub-Login: cktiel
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
