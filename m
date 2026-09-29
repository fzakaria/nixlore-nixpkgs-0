From: "foundationkitty" <45774850+foundationkitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ticktick: 8.0.11 -> 8.0.20
Date: Tue, 29 Sep 2026 21:34:07 +0000
Message-ID: <568393.patch.8501bdf2fd0c@nixpkgs.nixlore.dev>
In-Reply-To: <568393@nixpkgs.nixlore.dev>
References: <568393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568393/commits/8501bdf2fd0cf6e9269adcce9ce5382fff561e6e
X-GitHub-Login: foundationkitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/ticktick/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/ticktick/package.nix b/pkgs/by-name/ti/ticktick/package.nix
index 02c1ac8bf960..bdd8cddf317a 100644
--- a/pkgs/by-name/ti/ticktick/package.nix
+++ b/pkgs/by-name/ti/ticktick/package.nix
@@ -19,18 +19,18 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ticktick";
-  version = "8.0.11";
+  version = "8.0.20";
 
   src =
     if stdenv.hostPlatform.system == "x86_64-linux" then
       fetchurl {
         url = "${baseUrl}/linux/linux_deb_x64/ticktick-${finalAttrs.version}-amd64.deb";
-        hash = "sha256-zXZF3n2lqdF8pTdR/giN8iQ3fubxnUYo4u5lwkJd2k4=";
+        hash = "sha256-+XDYvG0qR9P2S68Rd+z3RhLD/jvGB3a7nDyvj2awNGc=";
       }
     else if stdenv.hostPlatform.system == "aarch64-linux" then
       fetchurl {
         url = "${baseUrl}/linux/linux_deb_arm64/ticktick-${finalAttrs.version}-arm64.deb";
-        hash = "sha256-LEiomT1Xw/5KYuSGXBH1lgPzBAI1gRxC5C/jZysPqYM=";
+        hash = "sha256-vNpWuhKl8E042MfZ5smX0Z8O/zISjc+mB9Ws7AbELXE=";
       }
     else
       throw "Unsupported system: ${stdenv.hostPlatform.system}";
