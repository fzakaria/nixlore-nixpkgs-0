From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codeql: 2.27.4 -> 2.27.6
Date: Fri, 04 Dec 2026 09:56:23 +0000
Message-ID: <597442.patch.94effc4eb430@nixpkgs.nixlore.dev>
In-Reply-To: <597442@nixpkgs.nixlore.dev>
References: <597442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597442/commits/94effc4eb43046fd2b6b10854441983a8ae5c249
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codeql/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/codeql/package.nix b/pkgs/by-name/co/codeql/package.nix
index 8775d38a53c6..fd0f7d4d20db 100644
--- a/pkgs/by-name/co/codeql/package.nix
+++ b/pkgs/by-name/co/codeql/package.nix
@@ -25,7 +25,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "codeql";
-  version = "2.27.4";
+  version = "2.27.6";
 
   dontConfigure = true;
   dontBuild = true;
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     url = "https://github.com/github/codeql-cli-binaries/releases/download/v${version}/codeql-${platform}.zip";
     hash =
       {
-        x86_64-linux = "sha256-gDEusgeeuKGEYcJkgZOzQKJvlGohnhAY2loguWxOwrU=";
+        x86_64-linux = "sha256-GInG6a0jB4vdHFaSYYOlABLTdyg3RHMBRuJoBN5UKTg=";
         aarch64-linux = "sha256-skJmDV8dLXZiZUwp2aMfxnOel/BeuCRWYWnybuJqg5g=";
       }
       .${stdenv.hostPlatform.system};
