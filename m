From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] confluent-cli: 4.82.0 -> 4.83.0
Date: Wed, 18 Nov 2026 08:34:11 +0000
Message-ID: <589816.patch.5cb8c7798588@nixpkgs.nixlore.dev>
In-Reply-To: <589816@nixpkgs.nixlore.dev>
References: <589816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589816/commits/5cb8c77985885dfa8654b3098082e3ae9b2d6679
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/confluent-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/confluent-cli/package.nix b/pkgs/by-name/co/confluent-cli/package.nix
index c72328bd69a9..4d423545d190 100644
--- a/pkgs/by-name/co/confluent-cli/package.nix
+++ b/pkgs/by-name/co/confluent-cli/package.nix
@@ -9,7 +9,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "confluent-cli";
-  version = "4.82.0";
+  version = "4.83.0";
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -30,9 +30,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     fetchurl {
       url = "https://s3-us-west-2.amazonaws.com/confluent.cloud/confluent-cli/archives/${finalAttrs.version}/confluent_${finalAttrs.version}_${system}.tar.gz";
       hash = selectSystem {
-        x86_64-linux = "sha256-Lc1aRoTgqiyLlvaIbPRUt5ANJubfnZ9dv81VJCjUGOI=";
-        aarch64-linux = "sha256-Z7AHZLAc6UlRT6+v5R4MvfOKEulZKxHLwtMBPA0fm1U=";
-        aarch64-darwin = "sha256-CSzVA0qPFiYnMsUEp1d8WuxDlq1Sey5yMvcgSbHEGeQ=";
+        x86_64-linux = "sha256-u8MccMt0fn9NeL81GFSFY8U1dTXzWo0dLpuMOOrujEQ=";
+        aarch64-linux = "sha256-4+vLk3AtNcpxNAQT4wgkZNlNeOd+SmxoROGwfT+VRgc=";
+        aarch64-darwin = "sha256-Xjrq8tauWP/hag1ijUOOusnOPn8uOeRg+qCarmfJgg4=";
       };
     };
 
