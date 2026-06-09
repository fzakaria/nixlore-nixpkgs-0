From: "celeste" <vmfunc.lc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sif: 0-unstable-2026-04-24 -> 0-unstable-2026-06-09
Date: Tue, 09 Jun 2026 22:24:59 +0000
Message-ID: <530117.patch.c37d6043347f@nixpkgs.nixlore.dev>
In-Reply-To: <530117@nixpkgs.nixlore.dev>
References: <530117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530117/commits/c37d6043347f41af801398075397ebf7aaadb9ed
X-GitHub-Login: vmfunc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sif/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/si/sif/package.nix b/pkgs/by-name/si/sif/package.nix
index 115e3726e9ff..be7c7678278a 100644
--- a/pkgs/by-name/si/sif/package.nix
+++ b/pkgs/by-name/si/sif/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule {
   pname = "sif";
-  version = "0-unstable-2026-04-24";
+  version = "0-unstable-2026-06-09";
 
   src = fetchFromGitHub {
     owner = "vmfunc";
     repo = "sif";
-    rev = "bf802a7c0b83e7ba41b837fe9e1e3265e52d11f1";
-    hash = "sha256-wkK3VCvpS2ETbAvgb5onsluLy1pXj0u8kpFy9AtvaBk=";
+    rev = "83ac92a4b82a0ab92257c580c9b6a3b82ab66af9";
+    hash = "sha256-VeURSRwvuh+VJd94mG2F8wQWD6NIitxqwRQr3IJ0QzU=";
   };
 
-  vendorHash = "sha256-1U8LV5ZVQkMZUK282FE42RRXdWz7HcpzOK03mA0f0r0=";
+  vendorHash = "sha256-fR63/dStMsZon22vancuLWIAvZiEYMLjMwY1kmRDNgM=";
 
   subPackages = [ "cmd/sif" ];
 
