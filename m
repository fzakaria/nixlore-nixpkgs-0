From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopls: 0.20.0 -> 0.21.0-pre.1
Date: Sat, 29 Nov 2025 13:46:18 +0000
Message-ID: <466271.patch.b3a2f57d5687@nixpkgs.nixlore.dev>
In-Reply-To: <466271@nixpkgs.nixlore.dev>
References: <466271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466271/commits/b3a2f57d568781225414a546835e26651c58c3e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopls/package.nix b/pkgs/by-name/go/gopls/package.nix
index 989467a30011..c0e87d0bcdd4 100644
--- a/pkgs/by-name/go/gopls/package.nix
+++ b/pkgs/by-name/go/gopls/package.nix
@@ -11,17 +11,17 @@
 
 buildGoLatestModule (finalAttrs: {
   pname = "gopls";
-  version = "0.20.0";
+  version = "0.21.0-pre.1";
 
   src = fetchFromGitHub {
     owner = "golang";
     repo = "tools";
     tag = "gopls/v${finalAttrs.version}";
-    hash = "sha256-DYYitsrdH4nujDFJgdkObEpgElhXI7Yk2IpA/EVVLVo=";
+    hash = "sha256-QPOMxxYQFV9EyCMg0c/MKY5vxYqGHSyaaUGT3ZpfgHo=";
   };
 
   modRoot = "gopls";
-  vendorHash = "sha256-J6QcefSs4XtnktlzG+/+aY6fqkHGd9MMZqi24jAwcd0=";
+  vendorHash = "sha256-P/NElpOUzsjqG0RUE7i6vZDVUu8vzaqL8cL+XMEvpk8=";
 
   # https://github.com/golang/tools/blob/9ed98faa/gopls/main.go#L27-L30
   ldflags = [ "-X main.version=v${finalAttrs.version}" ];
