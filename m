From: "celeste" <celeste@collar.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sif: 0-unstable-2026-06-09 -> 0-unstable-2026-06-11
Date: Thu, 11 Jun 2026 02:41:30 +0000
Message-ID: <530572.patch.465833524f2a@nixpkgs.nixlore.dev>
In-Reply-To: <530572@nixpkgs.nixlore.dev>
References: <530572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530572/commits/465833524f2ae3b012e16a67ca4cf089479a0f69
X-GitHub-Login: vmfunc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sif/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/si/sif/package.nix b/pkgs/by-name/si/sif/package.nix
index be7c7678278a..5894dd26141f 100644
--- a/pkgs/by-name/si/sif/package.nix
+++ b/pkgs/by-name/si/sif/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule {
   pname = "sif";
-  version = "0-unstable-2026-06-09";
+  version = "0-unstable-2026-06-11";
 
   src = fetchFromGitHub {
     owner = "vmfunc";
     repo = "sif";
-    rev = "83ac92a4b82a0ab92257c580c9b6a3b82ab66af9";
-    hash = "sha256-VeURSRwvuh+VJd94mG2F8wQWD6NIitxqwRQr3IJ0QzU=";
+    rev = "d62919523abfecd06e07ba6528b15e9861bd747c";
+    hash = "sha256-T/HIvcXG3OpSK7xhZpYnCWv4KsRn0bnLhyouPjgwUoE=";
   };
 
-  vendorHash = "sha256-fR63/dStMsZon22vancuLWIAvZiEYMLjMwY1kmRDNgM=";
+  vendorHash = "sha256-rOAubGbeDPl0LJovksKRfYJmUvU6hmx3Ht12M7eLiOA=";
 
   subPackages = [ "cmd/sif" ];
 
