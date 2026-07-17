From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _1password-cli: 2.34.1 -> 2.38.2-beta.01
Date: Fri, 17 Jul 2026 00:51:21 +0000
Message-ID: <542758.patch.ca1d1f4e70a0@nixpkgs.nixlore.dev>
In-Reply-To: <542758@nixpkgs.nixlore.dev>
References: <542758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542758/commits/ca1d1f4e70a073633e615cfc07bf9e3076b26b5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_1/_1password-cli/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/_1/_1password-cli/package.nix b/pkgs/by-name/_1/_1password-cli/package.nix
index 6595b170e8e3..9c0e34839eb7 100644
--- a/pkgs/by-name/_1/_1password-cli/package.nix
+++ b/pkgs/by-name/_1/_1password-cli/package.nix
@@ -24,13 +24,13 @@ let
     if extension == "zip" then fetchzip args else fetchurl args;
 
   pname = "1password-cli";
-  version = "2.34.1";
+  version = "2.38.2-beta.01";
   sources = {
-    aarch64-linux = fetch "linux_arm64" "sha256-uEukRq71eeayvNguD9XepvP1Br5AkE2Ag/Chv2idf4A=" "zip";
-    i686-linux = fetch "linux_386" "sha256-p/F3YZLJnlimrVE2qxTHvIB4m47kuwhoCWTC40VIvMs=" "zip";
-    x86_64-linux = fetch "linux_amd64" "sha256-oAABMlwwv5X91TT6FK2aPpg+e2CvmHT1rqIVRTjQNCQ=" "zip";
+    aarch64-linux = fetch "linux_arm64" "sha256-RZpDhSIMA5rYNea0bmGnbXKvZ4PUHUVF5mclDKVLLYE=" "zip";
+    i686-linux = fetch "linux_386" "sha256-To1xzagoMcA/EGiw3BlPVGEBL60e5E6N4FpjfhDc0XQ=" "zip";
+    x86_64-linux = fetch "linux_amd64" "sha256-Ut61t5L2j8RnmEP73CT2UbYI32tL3jjc4fq8LUsGaGk=" "zip";
     aarch64-darwin =
-      fetch "apple_universal" "sha256-vp1Y1M6DUanx1CAVhLrqgBovwws6Y/5jOgnwTZE8Hhc="
+      fetch "apple_universal" "sha256-xu4RkpUKJXt0u+FCNjww5zEjUU1VaHSSdIimJIf+GXw="
         "pkg";
   };
   platforms = builtins.attrNames sources;
