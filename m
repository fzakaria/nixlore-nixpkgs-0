From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] watt: 1.2.0 -> 1.4.0
Date: Tue, 28 Jul 2026 15:54:23 +0000
Message-ID: <546739.patch.3e780aed1892@nixpkgs.nixlore.dev>
In-Reply-To: <546739@nixpkgs.nixlore.dev>
References: <546739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546739/commits/3e780aed1892f8562e5c179a23b8801eb1bc0696
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/watt/package.nix b/pkgs/by-name/wa/watt/package.nix
index 0181a43cb306..320ad255bb7a 100644
--- a/pkgs/by-name/wa/watt/package.nix
+++ b/pkgs/by-name/wa/watt/package.nix
@@ -9,16 +9,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "watt";
-  version = "1.2.0";
+  version = "1.4.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "notashelf";
     repo = "watt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mb7z1NHhS5DtFNzi/H/XQR5RfhYY5ELxJg8DFMWtzmU=";
+    hash = "sha256-l908cT/YC8n31CIzck44Z+wcf9iwwTj+9WHSSmsgEzI=";
   };
-  cargoHash = "sha256-2eHr88gMfiwimpcPa/ZQ08C2YalO91fH6BSvcyLNcso=";
+  cargoHash = "sha256-FVsEyv4mkK7b0yiRZpvI8RsFUZSNquYWPYNiNLkmxRQ=";
 
   cargoBuildFlags = [
     "-p=watt"
