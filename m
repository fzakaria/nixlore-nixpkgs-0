From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] singularity: 4.4.2 -> 4.6.0
Date: Mon, 02 Nov 2026 10:39:09 +0000
Message-ID: <582186.patch.b51386a83d71@nixpkgs.nixlore.dev>
In-Reply-To: <582186@nixpkgs.nixlore.dev>
References: <582186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582186/commits/b51386a83d7143e373e0c6a15e9ad3c6b255d61f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sylabs/singularity/compare/v4.4.2...v4.6.0

Changelog: https://github.com/sylabs/singularity/releases/tag/v4.6.0
---
 pkgs/applications/virtualization/singularity/packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/singularity/packages.nix b/pkgs/applications/virtualization/singularity/packages.nix
index fdac8c6cbc94..12e6f4fb22b1 100644
--- a/pkgs/applications/virtualization/singularity/packages.nix
+++ b/pkgs/applications/virtualization/singularity/packages.nix
@@ -46,19 +46,19 @@ let
     (callPackage
       (import ./generic.nix rec {
         pname = "singularity-ce";
-        version = "4.4.2";
+        version = "4.6.0";
         projectName = "singularity";
 
         src = fetchFromGitHub {
           owner = "sylabs";
           repo = "singularity";
           tag = "v${version}";
-          hash = "sha256-cXWDRpRj8QTdbr7pNz9JeHwAV8gRASHCFq4gXPEbqfg=";
+          hash = "sha256-fh2MTS44V79AjI9T753TzezbXSnjphNy0CsZXoaJk9A=";
         };
 
         # Override vendorHash with overrideAttrs.
         # See https://nixos.org/manual/nixpkgs/unstable/#buildGoModule-vendorHash
-        vendorHash = "sha256-4PoFLMkZfYsHpFLn/rfVSqct3LwhLzJ94bVfmHDxPYQ=";
+        vendorHash = "sha256-cx9lIbQKVE2IzeW4GJkhinDYE53e49IZoyu9Fv4WrK0=";
 
         extraConfigureFlags = [
           # Do not build squashfuse from the Git submodule sources, use Nixpkgs provided version
