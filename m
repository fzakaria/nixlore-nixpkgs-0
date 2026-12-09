From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] confluent-cli: 4.83.0 -> 4.84.0
Date: Wed, 09 Dec 2026 16:19:41 +0000
Message-ID: <599901.patch.4d56d1280df0@nixpkgs.nixlore.dev>
In-Reply-To: <599901@nixpkgs.nixlore.dev>
References: <599901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599901/commits/4d56d1280df0f474c2c1be7002c386c137622d4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/confluent-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/confluent-cli/package.nix b/pkgs/by-name/co/confluent-cli/package.nix
index 4d423545d190..1d08f4340e65 100644
--- a/pkgs/by-name/co/confluent-cli/package.nix
+++ b/pkgs/by-name/co/confluent-cli/package.nix
@@ -9,7 +9,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "confluent-cli";
-  version = "4.83.0";
+  version = "4.84.0";
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -30,9 +30,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     fetchurl {
       url = "https://s3-us-west-2.amazonaws.com/confluent.cloud/confluent-cli/archives/${finalAttrs.version}/confluent_${finalAttrs.version}_${system}.tar.gz";
       hash = selectSystem {
-        x86_64-linux = "sha256-u8MccMt0fn9NeL81GFSFY8U1dTXzWo0dLpuMOOrujEQ=";
-        aarch64-linux = "sha256-4+vLk3AtNcpxNAQT4wgkZNlNeOd+SmxoROGwfT+VRgc=";
-        aarch64-darwin = "sha256-Xjrq8tauWP/hag1ijUOOusnOPn8uOeRg+qCarmfJgg4=";
+        x86_64-linux = "sha256-/DU3LZKnVgvtdUnr8T1oik0kXs5oTejpE0kWlWqx9MU=";
+        aarch64-linux = "sha256-tmhABn4ZcLEAKNf1C3TJehm7kFcb6JICiF9iYKw+JtY=";
+        aarch64-darwin = "sha256-9i20QCkWAGK2bMNhwAYTsaenrRVQtK0EGjRhIOH3PRQ=";
       };
     };
 
