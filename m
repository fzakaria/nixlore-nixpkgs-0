From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ets: 0.3.1 -> 0.3.3
Date: Wed, 28 Oct 2026 01:24:50 +0000
Message-ID: <579883.patch.7e7c21592ebb@nixpkgs.nixlore.dev>
In-Reply-To: <579883@nixpkgs.nixlore.dev>
References: <579883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579883/commits/7e7c21592ebb139375352f2ad4aa6d259b4db476
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ets/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/et/ets/package.nix b/pkgs/by-name/et/ets/package.nix
index 598f6ac6468d..39dab8e5a346 100644
--- a/pkgs/by-name/et/ets/package.nix
+++ b/pkgs/by-name/et/ets/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ets";
-  version = "0.3.1";
+  version = "0.3.3";
 
   src = fetchFromGitHub {
     owner = "gdubicki";
     repo = "ets";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-LnNd4rAMJliWKbL4uVl11BAa9FPUcLwVSWnFe1vEk7g=";
+    hash = "sha256-73U5UqEKAee7Qhqeeqrojk7XDIfyfgtREhVY6VgX+2I=";
   };
 
   vendorHash = "sha256-lzukgI/7gxlWHY81MkK1CzpUUaZ4B+4xZ0RSZUpL62c=";
