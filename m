From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscodium: 1.126.04524 -> 1.140.06880
Date: Wed, 14 Oct 2026 13:55:50 +0000
Message-ID: <574015.patch.96ad5646fc8e@nixpkgs.nixlore.dev>
In-Reply-To: <574015@nixpkgs.nixlore.dev>
References: <574015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574015/commits/96ad5646fc8ef56754d867c2dca43827f373d028
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscodium.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index cf830ab99fbd..caf5cb786ffe 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -26,11 +26,11 @@ let
 
   hash =
     {
-      x86_64-linux = "sha256-rfNUjfBV0Y5HbN7oh0iLp0hrh5rZmjGlRsa1xf8pbCQ=";
-      aarch64-linux = "sha256-c9h9RtTcII/hLASX3GB6qwpuK/My9UoLaCajoaoyvDQ=";
-      aarch64-darwin = "sha256-8h7lJinrXjnAVdrqcBGLemBVxjmuzz2tBeGZeprYOsA=";
-      loongarch64-linux = "sha256-p8hwOg5BbVvJGeQoBrgtd4gHsYmwEhsF/I+bk8gzIo4=";
-      riscv64-linux = "sha256-sAc24D+ylgYGLBBcGABJv3VXx/d4fQ/5LiKfVAP/SRU=";
+      x86_64-linux = "sha256-YSI7dPnkCDQRcxHsQXfLOG0JuEwark+eZ0yWWAVpzvM=";
+      aarch64-linux = "sha256-pXvg1Sit99ZQgxjjfb2YLWlb+RUB4yTDfpfhHVs3WBE=";
+      aarch64-darwin = "sha256-OguhoTttdD95/8IL69ei74urK0DlS8yA+uEj2p7VUuA=";
+      loongarch64-linux = "sha256-udOyUGFJWI4JHiMhdifLbJ6riYY84MRaxFEv1C+IxzU=";
+      riscv64-linux = "sha256-9gtdz2kuA7DXw69bDXjcZIhpJrckCysrVmBaRIR60ww=";
     }
     .${system} or throwSystem;
 
@@ -41,8 +41,8 @@ buildVscode rec {
 
   # Please backport all compatible updates to the stable release.
   # This is important for the extension ecosystem.
-  version = "1.126.04524";
-  vscodeVersion = "1.126.0";
+  version = "1.140.06880";
+  vscodeVersion = "1.140.0";
   pname = "vscodium";
 
   executableName = "codium";
