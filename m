From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-posh: 32.0.0 -> 33.4.1
Date: Thu, 26 Nov 2026 09:51:56 +0000
Message-ID: <593525.patch.725cb6b0a5c0@nixpkgs.nixlore.dev>
In-Reply-To: <593525@nixpkgs.nixlore.dev>
References: <593525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593525/commits/725cb6b0a5c0c125811c4639d5b68191f533e91b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oh-my-posh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oh/oh-my-posh/package.nix b/pkgs/by-name/oh/oh-my-posh/package.nix
index 15b5d695115c..c504f6b82721 100644
--- a/pkgs/by-name/oh/oh-my-posh/package.nix
+++ b/pkgs/by-name/oh/oh-my-posh/package.nix
@@ -7,16 +7,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "oh-my-posh";
-  version = "32.0.0";
+  version = "33.4.1";
 
   src = fetchFromGitHub {
     owner = "jandedobbeleer";
     repo = "oh-my-posh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pj9HKXEhp6uKpC1LxrN7XEczpy6A/5U1S88+VTm6qLQ=";
+    hash = "sha256-xWloizNdR+1ddrRjrRzWP/0PQ7r2rMHejEBAzk+Z1U8=";
   };
 
-  vendorHash = "sha256-Hf1k+x0BGZBmsOTS0fFjNC8kmWNQpmK497UUJlaupIA=";
+  vendorHash = "sha256-Oq5S3zlhryG22dM03ymEtammorrdg+TGNcml2/21OEY=";
 
   sourceRoot = "${finalAttrs.src.name}/src";
 
