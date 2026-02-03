From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibmcloud-cli: 2.40.0 -> 2.46.0
Date: Tue, 03 Feb 2026 21:05:14 +0000
Message-ID: <486683.patch.157fedb909ff@nixpkgs.nixlore.dev>
In-Reply-To: <486683@nixpkgs.nixlore.dev>
References: <486683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486683/commits/157fedb909ff29d7eb21e930db87adcec3a107d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ib/ibmcloud-cli/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ib/ibmcloud-cli/package.nix b/pkgs/by-name/ib/ibmcloud-cli/package.nix
index ae09b5cb8e96..523178e13ab7 100644
--- a/pkgs/by-name/ib/ibmcloud-cli/package.nix
+++ b/pkgs/by-name/ib/ibmcloud-cli/package.nix
@@ -25,18 +25,18 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ibmcloud-cli";
-  version = "2.40.0";
+  version = "2.46.0";
 
   src = fetchurl {
     url = "https://download.clis.cloud.ibm.com/ibm-cloud-cli/${finalAttrs.version}/binaries/IBM_Cloud_CLI_${finalAttrs.version}_${platform}.tgz";
     hash =
       {
-        "aarch64-darwin" = "sha256-JrTFbufKjX9uUwUcfxCDjqbZx6drgSmqn0F/xtce/mE=";
-        "x86_64-linux" = "sha256-Zu6XFQeD9Dlny6cex7X6P428MiQftwn9RR4QL3H/0AU=";
-        "aarch64-linux" = "sha256-pfHhAszhbbLKkJnwP94dCaDZNFTLr+2tnO3aHxOch+U=";
-        "i686-linux" = "sha256-v8azVYFa6bBAPJZoOnLr3W+spQZlPFmR92wNTvtRS34=";
-        "powerpc64le-linux" = "sha256-L3cBkNV0iMNhk6b/v1i3JcQJ1SxbffOrs5xqMEOTMY8=";
-        "s390x-linux" = "sha256-UIBu8konMu8Y2U4mix8H9T6Y/2plVVnoiJJgKhGgGs4=";
+        "aarch64-darwin" = "sha256-BxSEmQNIiT3nbBFQdVdo7bJsqtZfq35DyxlJX70/EmU=";
+        "x86_64-linux" = "sha256-0FaW6eaJJ5YQWjfMIXf4I5spjG8kFeqwH2vm9BNTBzI=";
+        "aarch64-linux" = "sha256-wZYB9SCIJWl6rZGJnRTevsl/sE2Rel1m6LIp+ZilYng=";
+        "i686-linux" = "sha256-Ns6tyj1O7NFirhrX3uZHo9PfzVHRLWFT1s+FUsHVM80=";
+        "powerpc64le-linux" = "sha256-9uRDpXoegEpEqbp5JDTI4DmoTD2mS2qE3yJNa4wKlPE=";
+        "s390x-linux" = "sha256-3Ayp7CkZvwZNKXF0zcQi4rMIa3h2kTnRUHYB/e3P7+E=";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
