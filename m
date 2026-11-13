From: "Mateusz Wykurz" <wykurz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rcp: 0.40.0 -> 0.42.0
Date: Fri, 13 Nov 2026 03:44:28 +0000
Message-ID: <587494.patch.4861f030e46b@nixpkgs.nixlore.dev>
In-Reply-To: <587494@nixpkgs.nixlore.dev>
References: <587494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587494/commits/4861f030e46bc00e2a6078fe8658736f1a048cda
X-GitHub-Login: wykurz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wykurz/rcp/blob/v0.42.0/CHANGELOG.md

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/rc/rcp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rc/rcp/package.nix b/pkgs/by-name/rc/rcp/package.nix
index 141921805f05..ec32ef54184e 100644
--- a/pkgs/by-name/rc/rcp/package.nix
+++ b/pkgs/by-name/rc/rcp/package.nix
@@ -8,16 +8,16 @@
 
 pkgsStatic.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rcp";
-  version = "0.40.0";
+  version = "0.42.0";
 
   src = fetchFromGitHub {
     owner = "wykurz";
     repo = "rcp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-xAuKhgnH5j5NioXDivwpaZFKkkTzGWJglbmVw5koaqE=";
+    hash = "sha256-3vpIPj376RKrgFKAKE0Y4bhHrc3/UNlth4xq2OnziBg=";
   };
 
-  cargoHash = "sha256-hNZhL+kZgm2pX28mKdCgpGyBexI33idlEfPB8OmgGOY=";
+  cargoHash = "sha256-OtaxWhT9X4stYY/hDYd632YHoQwX2B4FpqYufmlAK3M=";
 
   # Enable upstream's Nix sandbox test filter without replacing nixpkgs'
   # target-specific Rust flags. Keep this config identical in both phases so
