From: "ArctixTheFox" <135454469+ArctixTheFox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitnuro: 1.4.2 -> 1.5.0
Date: Tue, 23 Sep 2025 12:15:58 +0000
Message-ID: <445522.patch.87682514713c@nixpkgs.nixlore.dev>
In-Reply-To: <445522@nixpkgs.nixlore.dev>
References: <445522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445522/commits/87682514713ca45e6f22a1fca5a5455d7e5c99e8
X-GitHub-Login: ArctixTheFox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitnuro/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitnuro/package.nix b/pkgs/by-name/gi/gitnuro/package.nix
index b57d50a74af0..f07b58723a7a 100644
--- a/pkgs/by-name/gi/gitnuro/package.nix
+++ b/pkgs/by-name/gi/gitnuro/package.nix
@@ -11,18 +11,18 @@
 
 stdenv.mkDerivation rec {
   pname = "gitnuro";
-  version = "1.4.2";
+  version = "1.5.0";
 
   src = fetchurl (
     if stdenv.hostPlatform.system == "x86_64-linux" then
       {
         url = "https://github.com/JetpackDuba/Gitnuro/releases/download/v${version}/Gitnuro-linux-x86_64-${version}.jar";
-        hash = "sha256-1lwuLPR6b1+I2SWaYaVrZkMcYVRAf1R7j/AwjQf03UM=";
+        hash = "sha256-EoBjw98O5gO2wTO34KMiFeteryYapZC83MUfIqxtbmQ=";
       }
     else if stdenv.hostPlatform.system == "aarch64-linux" then
       {
         url = "https://github.com/JetpackDuba/Gitnuro/releases/download/v${version}/Gitnuro-linux-arm_aarch64-${version}.jar";
-        hash = "sha256-wnHW1YK4FKi5EDF/E0S+yr0tugtv3qVlCbT3+x9bM8s=";
+        hash = "sha256-oAmCapu9xFS1LMasj21q39Q/4yjLh6MZx79tC8Yjlec=";
       }
     else
       throw "Unsupported architecture: ${stdenv.hostPlatform.system}"
