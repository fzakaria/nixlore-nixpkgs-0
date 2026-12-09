From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _1password-cli: 2.42.0 -> 2.43.0
Date: Wed, 09 Dec 2026 07:32:14 +0000
Message-ID: <599718.patch.df5025ca92a8@nixpkgs.nixlore.dev>
In-Reply-To: <599718@nixpkgs.nixlore.dev>
References: <599718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599718/commits/df5025ca92a8735dc7921c98625499578e1d7f08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_1/_1password-cli/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/_1/_1password-cli/package.nix b/pkgs/by-name/_1/_1password-cli/package.nix
index ceeacf3541cd..59ea2c8d50ea 100644
--- a/pkgs/by-name/_1/_1password-cli/package.nix
+++ b/pkgs/by-name/_1/_1password-cli/package.nix
@@ -24,13 +24,13 @@ let
     if extension == "zip" then fetchzip args else fetchurl args;
 
   pname = "1password-cli";
-  version = "2.42.0";
+  version = "2.43.0";
   sources = {
-    aarch64-linux = fetch "linux_arm64" "sha256-h6sqoglGsuOo10Mm78SRqHkF9wOqaZWuGoqeKPo/MLw=" "zip";
-    i686-linux = fetch "linux_386" "sha256-C8aPVnFBR5TwtJNFCzXshMg5yqLF40KlJ/vuXgGaBW0=" "zip";
-    x86_64-linux = fetch "linux_amd64" "sha256-RDKl3j74wA4PHjQdXWXfesAVL/C8Vuv9bkfeYCGfGEA=" "zip";
+    aarch64-linux = fetch "linux_arm64" "sha256-7RdPLh0XNsnusIFDFtS0voYbOmbPzik+pMppSflgh2E=" "zip";
+    i686-linux = fetch "linux_386" "sha256-JDp4JFpNv/zZSpzrPZ3K2HoA8/RJHfpDHrkgjneazZM=" "zip";
+    x86_64-linux = fetch "linux_amd64" "sha256-FZMuZKEAhcE/3bY1xhvi8isl/FtRvccihJek9XdjbYs=" "zip";
     aarch64-darwin =
-      fetch "apple_universal" "sha256-gGfcsNLfn2B57i6BXv744fkXpcS18SOtEbPtlK7JGfk="
+      fetch "apple_universal" "sha256-kXLAKVtulA6cmXMtheNGD8nOtCDzHLO+d6osMzVty04="
         "pkg";
   };
   platforms = builtins.attrNames sources;
