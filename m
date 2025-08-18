From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trilium-next-desktop: 0.97.2 -> 0.98.0
Date: Mon, 18 Aug 2025 21:56:22 +0000
Message-ID: <434845.patch.7da40266f7ad@nixpkgs.nixlore.dev>
In-Reply-To: <434845@nixpkgs.nixlore.dev>
References: <434845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434845/commits/7da40266f7ad05084c7fbc95a8fe0c530eb57d3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trilium-next-desktop/package.nix | 10 +++++-----
 pkgs/by-name/tr/trilium-next-server/package.nix  |  6 +++---
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/tr/trilium-next-desktop/package.nix b/pkgs/by-name/tr/trilium-next-desktop/package.nix
index 08ecf72c2075..272a901279d3 100644
--- a/pkgs/by-name/tr/trilium-next-desktop/package.nix
+++ b/pkgs/by-name/tr/trilium-next-desktop/package.nix
@@ -15,7 +15,7 @@
 
 let
   pname = "trilium-next-desktop";
-  version = "0.97.2";
+  version = "0.98.0";
 
   triliumSource = os: arch: sha256: {
     url = "https://github.com/TriliumNext/Trilium/releases/download/v${version}/TriliumNotes-v${version}-${os}-${arch}.zip";
@@ -26,10 +26,10 @@ let
   darwinSource = triliumSource "macos";
 
   # exposed like this for update.sh
-  x86_64-linux.sha256 = "12ms6knzaawryf7qisfnj5fj7v1icvkq7r0fpw55aajm7y0mpmf0";
-  aarch64-linux.sha256 = "0qgvasic531crlckwqn8mm9aimm7kliab2y7i264k60pb8h5spmp";
-  x86_64-darwin.sha256 = "1dam3ig7z21vi6icd4ww46smgn4d7kis3r51h0r5cvi8mc9ahq1i";
-  aarch64-darwin.sha256 = "0wysa3kacxryv1g1rmqm4ikjv9hfp1bqjcv1yn8drsi80zscm4lj";
+  x86_64-linux.sha256 = "0mfmy6zj70z5003yzpj364vycv9sdmvnv43yk0rbvx4giral9d0s";
+  aarch64-linux.sha256 = "1y1lpznml7rabcy23gj04s42g6hji4qvmmidg98yaaic27cr9dvc";
+  x86_64-darwin.sha256 = "163f07aa74wl29jk4csbp535rl4shsbxh2f4kkdbzi23m8fvmpx4";
+  aarch64-darwin.sha256 = "0pg617rb5kh3d3ci2sl25h2dci8p312igdl6sjjxmkr2ph70sbzp";
 
   sources = {
     x86_64-linux = linuxSource "x64" x86_64-linux.sha256;
diff --git a/pkgs/by-name/tr/trilium-next-server/package.nix b/pkgs/by-name/tr/trilium-next-server/package.nix
index a8f92ae6f744..6b30ec925710 100644
--- a/pkgs/by-name/tr/trilium-next-server/package.nix
+++ b/pkgs/by-name/tr/trilium-next-server/package.nix
@@ -7,12 +7,12 @@
 }:
 
 let
-  version = "0.97.2";
+  version = "0.98.0";
 
   serverSource_x64.url = "https://github.com/TriliumNext/Trilium/releases/download/v${version}/TriliumNotes-Server-v${version}-linux-x64.tar.xz";
-  serverSource_x64.sha256 = "1zbi1jh2iib6wcaab0wdhb2rhslmn06dn22h28h8jjj5qjpbqqz0";
+  serverSource_x64.sha256 = "1ga8w27vdlmqziyrpiy93b4z4vrj2s7d77xqjm0jw5nfqndh754v";
   serverSource_arm64.url = "https://github.com/TriliumNext/Trilium/releases/download/v${version}/TriliumNotes-Server-v${version}-linux-arm64.tar.xz";
-  serverSource_arm64.sha256 = "1a6gnfprskq0cqvg625dazqq39h89d3g9rssdcyw7w0a7kw8nfrv";
+  serverSource_arm64.sha256 = "0273qdkwljdcnb6pipj93bh4mgxid41xddrzwws3bi0fj88515yn";
 
   serverSource =
     if stdenv.hostPlatform.isx86_64 then
