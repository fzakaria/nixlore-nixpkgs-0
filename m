From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbgate: 7.2.4 -> 7.3.7
Date: Fri, 14 Aug 2026 16:57:12 +0000
Message-ID: <552710.patch.ebdc50dff318@nixpkgs.nixlore.dev>
In-Reply-To: <552710@nixpkgs.nixlore.dev>
References: <552710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552710/commits/ebdc50dff3183de654dcce5342f373e3f0559974
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbgate/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/db/dbgate/package.nix b/pkgs/by-name/db/dbgate/package.nix
index 83724d22158b..bf8e9419bf70 100644
--- a/pkgs/by-name/db/dbgate/package.nix
+++ b/pkgs/by-name/db/dbgate/package.nix
@@ -8,21 +8,21 @@
 
 let
   pname = "dbgate";
-  version = "7.2.4";
+  version = "7.3.7";
   src =
     fetchurl
       {
         aarch64-linux = {
           url = "https://github.com/dbgate/dbgate/releases/download/v${version}/dbgate-${version}-linux_arm64.AppImage";
-          hash = "sha256-9X8AyFcKy94blybAEU/H83Ku5oFQU4piVtCTNn4mobE=";
+          hash = "sha256-7cN2rHSisolZNRbZ0MyB+IhGaPENd0PyTwJe+fszTT0=";
         };
         x86_64-linux = {
           url = "https://github.com/dbgate/dbgate/releases/download/v${version}/dbgate-${version}-linux_x86_64.AppImage";
-          hash = "sha256-v3HPdY5so4IYY8tfk5mqjKOglCvcKk7uKYHV51DoiLM=";
+          hash = "sha256-/4BkiKtt9Pna7Lo1vAmFkabxtUmkINaSv6fiiIrKjto=";
         };
         aarch64-darwin = {
           url = "https://github.com/dbgate/dbgate/releases/download/v${version}/dbgate-${version}-mac_universal.dmg";
-          hash = "sha256-GPdDglP2DVGCdchvj1Q5oLU3+DSzTccUbH5LmHGRj/M=";
+          hash = "sha256-/BLYUHrHkFpXeElzYV8RbWH52VmUEIXN6UWe7BlnlUc=";
         };
       }
       .${stdenv.hostPlatform.system} or (throw "dbgate: ${stdenv.hostPlatform.system} is unsupported.");
