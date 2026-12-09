From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcx: 1.9.1 -> 1.10.0
Date: Wed, 09 Dec 2026 03:22:13 +0000
Message-ID: <599680.patch.23631c268f12@nixpkgs.nixlore.dev>
In-Reply-To: <599680@nixpkgs.nixlore.dev>
References: <599680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599680/commits/23631c268f124c61f6add07c1c68f2b4933642bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gc/gcx/package.nix b/pkgs/by-name/gc/gcx/package.nix
index a02a32e4f27d..00ab7e53990f 100644
--- a/pkgs/by-name/gc/gcx/package.nix
+++ b/pkgs/by-name/gc/gcx/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gcx";
-  version = "1.9.1";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "gcx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ehNAONaop/2Pde2C+pxx276rY0KavgrfPPRKp/RrzmU=";
+    hash = "sha256-ZyFyQYhNaGbSetr/tlq0/Nb+huAfP77YoE9bb+CxKyo=";
   };
 
-  vendorHash = "sha256-heXBPlfpB6oDlrIe9O4TDrIad+N8iM4oQ7/tWWNGEKw=";
+  vendorHash = "sha256-wSOtTuEuY0yxBM/hCkndLiFWZhxstcsDyic65wrBWak=";
 
   subPackages = [ "cmd/gcx" ];
 
