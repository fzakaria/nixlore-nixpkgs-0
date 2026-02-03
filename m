From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arp-scan-rs: 0.14.0 -> 0.15.1
Date: Tue, 03 Feb 2026 16:52:16 +0000
Message-ID: <486604.patch.f9167c78a7c3@nixpkgs.nixlore.dev>
In-Reply-To: <486604@nixpkgs.nixlore.dev>
References: <486604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486604/commits/f9167c78a7c39fe6a8a43e19251a73d58f1b44af
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kongbytes/arp-scan-rs/compare/v0.14.0...v0.15.1

Changelog: https://github.com/kongbytes/arp-scan-rs/releases/tag/v0.15.1
---
 pkgs/by-name/ar/arp-scan-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/arp-scan-rs/package.nix b/pkgs/by-name/ar/arp-scan-rs/package.nix
index 2eca53aff726..702eceec062b 100644
--- a/pkgs/by-name/ar/arp-scan-rs/package.nix
+++ b/pkgs/by-name/ar/arp-scan-rs/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "arp-scan-rs";
-  version = "0.14.0";
+  version = "0.15.1";
 
   src = fetchFromGitHub {
     owner = "kongbytes";
     repo = "arp-scan-rs";
     tag = "v${version}";
-    hash = "sha256-CLxeT2olrxRCJ12IZ1PvLW7ZuX0HPsoNuFyxmGBhB8w=";
+    hash = "sha256-cTV1mJjHXT3LHFpzOC867VNnhaBo7zuinT8qqd4joY0=";
   };
 
-  cargoHash = "sha256-lPE/mx4LzSOG1YjGol1f77oox4voZzp9RqrKYZAMoX0=";
+  cargoHash = "sha256-qTVgFUgDctfHavejoHeW0wRi3BNsr8NV+rL/2kykBGY=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
