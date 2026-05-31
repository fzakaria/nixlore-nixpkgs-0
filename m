From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gat: 0.27.3 -> 0.30.0
Date: Sun, 31 May 2026 19:01:59 +0000
Message-ID: <526457.patch.f25181cf7291@nixpkgs.nixlore.dev>
In-Reply-To: <526457@nixpkgs.nixlore.dev>
References: <526457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526457/commits/f25181cf72917e183141fc2cbdf0f73a31a94635
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/koki-develop/gat/compare/v0.27.3...v0.30.0

gat: fix darwin build failure

Co-authored-by: Hythera <87016780+Hythera@users.noreply.github.com>

gat: 0.30.1 -> 0.30.1

Diff: https://github.com/koki-develop/gat/compare/v0.30.1...v0.30.1
---
 pkgs/by-name/ga/gat/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gat/package.nix b/pkgs/by-name/ga/gat/package.nix
index 13a2fc1ad455..4eee5d2c8e38 100644
--- a/pkgs/by-name/ga/gat/package.nix
+++ b/pkgs/by-name/ga/gat/package.nix
@@ -2,20 +2,21 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  stdenv,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "gat";
-  version = "0.27.3";
+  version = "0.30.1";
 
   src = fetchFromGitHub {
     owner = "koki-develop";
     repo = "gat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PCHCBYflW+wUYzwlMOSno/xG5UX34QM9aG0RaCtC9h0=";
+    hash = "sha256-fIsnnmfl2RZVXIFypfINozVaGaV9bBNgjoqCdDn6PEs=";
   };
 
-  vendorHash = "sha256-tFEir5386McMi5i6Mk/6B4KPZhEucOcWAO2jECouDDg=";
+  vendorHash = "sha256-HHhvJNuoUHjHdQ864YpUWxRHCXeL/cd4EHSFq3N2mo4=";
 
   env.CGO_ENABLED = 0;
 
