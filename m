From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-vm-tools-headless: 13.1.0 -> 13.1.10
Date: Tue, 01 Dec 2026 21:33:19 +0000
Message-ID: <596289.patch.80d5663e185a@nixpkgs.nixlore.dev>
In-Reply-To: <596289@nixpkgs.nixlore.dev>
References: <596289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596289/commits/80d5663e185a0db589082f8908c5b9cd52c1feec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-vm-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
index 06e87eeeb82c..04780dc0593c 100644
--- a/pkgs/by-name/op/open-vm-tools/package.nix
+++ b/pkgs/by-name/op/open-vm-tools/package.nix
@@ -54,13 +54,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "open-vm-tools";
-  version = "13.1.0";
+  version = "13.1.10";
 
   src = fetchFromGitHub {
     owner = "vmware";
     repo = "open-vm-tools";
     tag = "stable-${finalAttrs.version}";
-    hash = "sha256-XDIgWp6imGVFrodDAncTKh4ohGkTQKulAw5AC4iQ/zc=";
+    hash = "sha256-sc8jZym1kwX4XXcz3LbEeEAEtpC4R8e4Lj80rbIfPPA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/open-vm-tools";
