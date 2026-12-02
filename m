From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonarqube-cli: 1.12.0.17622 -> 1.13.1.18209
Date: Wed, 02 Dec 2026 20:28:46 +0000
Message-ID: <596793.patch.e478a1bc6ad3@nixpkgs.nixlore.dev>
In-Reply-To: <596793@nixpkgs.nixlore.dev>
References: <596793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596793/commits/e478a1bc6ad3de5ce0c083d77ddb0c2ff2a4f293
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonarqube-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/so/sonarqube-cli/package.nix b/pkgs/by-name/so/sonarqube-cli/package.nix
index b798bfb460b1..b2d51955494b 100644
--- a/pkgs/by-name/so/sonarqube-cli/package.nix
+++ b/pkgs/by-name/so/sonarqube-cli/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "sonarqube-cli";
-  version = "1.12.0.17622";
+  version = "1.13.1.18209";
 
   src =
     let
@@ -27,15 +27,15 @@ stdenv.mkDerivation (finalAttrs: {
     {
       x86_64-linux = fetchurl {
         url = "${baseUrl}/linux/sonarqube-cli-${finalAttrs.version}-linux-x86-64.bin";
-        hash = "sha256-xpLmTa2J6p4jiOwzja1H+ocDlU4cDKivERvEPjSvqpk=";
+        hash = "sha256-suP6z2A4UUyEb3w8+it88KB2HIsFL8W3b+QkzfvJybc=";
       };
       aarch64-linux = fetchurl {
         url = "${baseUrl}/linux/sonarqube-cli-${finalAttrs.version}-linux-arm64.bin";
-        hash = "sha256-JYyxBuUHIfbli6DgvM0ciM3Bv+azlIcdxmQNxDyhL+o=";
+        hash = "sha256-zgGMjdps7xY0FqrXQtgZLFh8c6Ub1AvpRB9IeA8k80M=";
       };
       aarch64-darwin = fetchurl {
         url = "${baseUrl}/macos/sonarqube-cli-${finalAttrs.version}-macos-arm64.bin";
-        hash = "sha256-tkznF1+2zWOyd+aYEFIoX8S7BDfZgUTKdUwFTWaXKDg=";
+        hash = "sha256-9d4H6YCnhKFsU1rlHigW31lh4uzbE2IkFYvgh/Y+qeI=";
       };
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
