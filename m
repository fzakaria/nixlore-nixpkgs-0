From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfium-binaries: 7749 -> 7999
Date: Tue, 31 Mar 2026 12:50:57 +0000
Message-ID: <505341.patch.d6ffa4311371@nixpkgs.nixlore.dev>
In-Reply-To: <505341@nixpkgs.nixlore.dev>
References: <505341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505341/commits/d6ffa4311371e09bfddca21d5287297d9e5dcf08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfium-binaries/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pd/pdfium-binaries/package.nix b/pkgs/by-name/pd/pdfium-binaries/package.nix
index a605af9f7c2e..110d937134c7 100644
--- a/pkgs/by-name/pd/pdfium-binaries/package.nix
+++ b/pkgs/by-name/pd/pdfium-binaries/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdfium-binaries";
-  version = "7749";
+  version = "7999";
 
   src =
     let
@@ -26,15 +26,15 @@ stdenv.mkDerivation (finalAttrs: {
       hash =
         if withV8 then
           selectSystem {
-            x86_64-linux = "sha256-I3JTNnqXpDHwl+sOS/AlPj4znG2OFIqRxtJNhXD+w6I=";
-            aarch64-linux = "sha256-PBkwxcjsqeEElNC+V74h4P1e508IB/zXjGoQuwK6Krk=";
-            aarch64-darwin = "sha256-DpoPHGaFkjfOa3tXItYLeJpTLfRXOrjlN/+eyPEcgOQ=";
+            x86_64-linux = "sha256-tQP2pxChI6Gpw15jk5ctoc6KfmB6NvKK+K3ajwuU5UY=";
+            aarch64-linux = "sha256-zohMZ5TGaIDYqu/9BgepAfZuJSbRLAUr9aLc0O8CTrY=";
+            aarch64-darwin = "sha256-niaxW48kD2RZVKUWFL26JFhf2U3jWmwrLNxjDfqK9Ac=";
           }
         else
           selectSystem {
-            x86_64-linux = "sha256-0VaBPO4angdRqerquTjqizZWvGxrRP8k7DZXLw8Yqaw=";
-            aarch64-linux = "sha256-h7JJxmCg9GIaVMajNZb+AeClIeX8w9XWM2RYqGhPoUY=";
-            aarch64-darwin = "sha256-rJqrpCo+5bzqyUsRubGOsBZ8orV1dSuXfjADFJmxBOw=";
+            x86_64-linux = "sha256-QF81GieX0wjiXldBOoLSOUXjt9Q0ULgv5UFjh53FPgc=";
+            aarch64-linux = "sha256-bbbxOYJXYSzaGrMgOBlnDBiIKc5hxtuXFO8+c+ZCRNo=";
+            aarch64-darwin = "sha256-fcjUV48HIPLB9mPr1GAmzNKQp8zQhpqQvsZUoAZndA0=";
           };
       stripRoot = false;
     };
