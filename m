From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socklog: 2.1.1 -> 2.1.2
Date: Tue, 04 Nov 2025 21:05:47 +0000
Message-ID: <458601.patch.a723c4ec2b15@nixpkgs.nixlore.dev>
In-Reply-To: <458601@nixpkgs.nixlore.dev>
References: <458601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458601/commits/a723c4ec2b15cf946afcb1ca4091ef7415ffa13e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/socklog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/socklog/package.nix b/pkgs/by-name/so/socklog/package.nix
index 523a9f03aebf..56731a2d8ec6 100644
--- a/pkgs/by-name/so/socklog/package.nix
+++ b/pkgs/by-name/so/socklog/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "socklog";
-  version = "2.1.1";
+  version = "2.1.2";
 
   src = fetchurl {
     url = "https://smarden.org/socklog/socklog-${finalAttrs.version}.tar.gz";
-    hash = "sha256-6xk3JB1seyoEArSf/evwIrsvzaPgDBsaF66Lzx5KObo=";
+    hash = "sha256-e8ej+ejhWn55EoHAV0GkwM8N6G50hw/SxvTX55QrleY=";
   };
 
   sourceRoot = "admin/socklog-${finalAttrs.version}";
