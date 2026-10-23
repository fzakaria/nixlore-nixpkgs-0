From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linuxPackages.ajantv2: fix derivation name
Date: Fri, 23 Oct 2026 08:41:07 +0000
Message-ID: <577714.patch.e74a6fc5cd0d@nixpkgs.nixlore.dev>
In-Reply-To: <577714@nixpkgs.nixlore.dev>
References: <577714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577714/commits/e74a6fc5cd0d01f60fa56e71eaf3c019ab312758
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ajantv2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/ajantv2/default.nix b/pkgs/os-specific/linux/ajantv2/default.nix
index eaaecb9eb0fc..96318ac1dd44 100644
--- a/pkgs/os-specific/linux/ajantv2/default.nix
+++ b/pkgs/os-specific/linux/ajantv2/default.nix
@@ -5,7 +5,7 @@
   libajantv2,
 }:
 stdenv.mkDerivation (finalAttrs: {
-  name = "${finalAttrs.version}-${finalAttrs.version}-${kernel.version}";
+  name = "${finalAttrs.pname}-${finalAttrs.version}-${kernel.version}";
   pname = "ajantv2-module";
   version = libajantv2.version;
 
