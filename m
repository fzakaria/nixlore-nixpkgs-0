From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepcool-digital-linux: 0.8.3-alpha -> 0.10.1-alpha
Date: Fri, 03 Oct 2025 11:54:42 +0000
Message-ID: <448213.patch.6b834a03eb8e@nixpkgs.nixlore.dev>
In-Reply-To: <448213@nixpkgs.nixlore.dev>
References: <448213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448213/commits/6b834a03eb8effda0821793c3b82c4636c20ce8c
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Nortank12/deepcool-digital-linux/compare/v0.8.3-alpha...v0.10.1-alpha
Signed-off-by: NotAShelf <raf@notashelf.dev>
Change-Id: I6a6a6964325bf64ef1ceab315c968f4e24a5dbb9
---
 pkgs/by-name/de/deepcool-digital-linux/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/deepcool-digital-linux/package.nix b/pkgs/by-name/de/deepcool-digital-linux/package.nix
index 427b8393a67a..a329fa47966a 100644
--- a/pkgs/by-name/de/deepcool-digital-linux/package.nix
+++ b/pkgs/by-name/de/deepcool-digital-linux/package.nix
@@ -9,16 +9,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "deepcool-digital-linux";
-  version = "0.8.3-alpha";
+  version = "0.10.1-alpha";
 
   src = fetchFromGitHub {
     owner = "Nortank12";
     repo = "deepcool-digital-linux";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Whmjd6NCOUkE7hM3FaN7grMwcC/suL7AJDVSgnZSKzM=";
+    hash = "sha256-PWf59hF9sBONYj8/SNoy/kaAscPDr8/nIfPrS8zQHXo=";
   };
 
-  cargoHash = "sha256-K1pEbUyENPUS4QK0lztWmw8ov1fGrx8KHdODmSByfek=";
+  cargoHash = "sha256-R8E1SMRz4efFFKnjjfm+qLuKJlIMbElLcjQy8K+qb/w=";
 
   buildInputs = [ libudev-zero ];
 
