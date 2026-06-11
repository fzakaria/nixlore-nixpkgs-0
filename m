From: "Adriel Velazquez" <AdrielVelazquez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] antigravity-cli: 1.0.7 -> 1.0.8
Date: Thu, 11 Jun 2026 14:42:08 +0000
Message-ID: <530753.patch.1b8f4254ac04@nixpkgs.nixlore.dev>
In-Reply-To: <530753@nixpkgs.nixlore.dev>
References: <530753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530753/commits/1b8f4254ac04925f15cd0a1350a54b9d9620e871
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity-cli/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
index 173d3bad8acb..d26b21016e85 100644
--- a/pkgs/by-name/an/antigravity-cli/package.nix
+++ b/pkgs/by-name/an/antigravity-cli/package.nix
@@ -6,7 +6,7 @@
   versionCheckHook,
 }:
 let
-  wholeVersion = "1.0.8-5528783575449600"; # unfortunately this has dumb versioning
+  wholeVersion = "1.0.8-6513509081677824"; # unfortunately this has dumb versioning
   version = builtins.head (lib.splitString "-" wholeVersion);
 
   throwSystem = throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}";
@@ -14,19 +14,19 @@ let
   sourceData = {
     x86_64-linux = fetchurl {
       url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/${wholeVersion}/linux-x64/cli_linux_x64.tar.gz";
-      hash = "sha256-AEyMjOuzar2mYlUuAGTlFLNBZZsNU09/1A0qM9htE34=";
+      hash = "sha256-/BxcglSN6NqZdEbq50MypFW4bv2bCN37L0PqcuYz+e4=";
     };
     aarch64-linux = fetchurl {
       url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/${wholeVersion}/linux-arm/cli_linux_arm64.tar.gz";
-      hash = "sha256-C6+/uDFR+8SRbEdHdNdb4XsfQ/Kd/osRFjwJzcHcCLo=";
+      hash = "sha256-QWQevvVezRdubRbG3V64C/XMHunfDsdA1OM8yhHoCHA=";
     };
     aarch64-darwin = fetchurl {
       url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/${wholeVersion}/darwin-arm/cli_mac_arm64.tar.gz";
-      hash = "sha256-BLYP6zMWtjBWToZQY0vFha2drzN+sDqUgAxE0t+ciRk=";
+      hash = "sha256-j+/brIYCKjIOa0KSGZHt4Ic4tjTzOrfPtA4J8iY9tHE=";
     };
     x86_64-darwin = fetchurl {
       url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/${wholeVersion}/darwin-x64/cli_mac_x64.tar.gz";
-      hash = "sha256-yr3P7MEynP0M8dhKQftuGClpg5UZ2es7MTQLMeRp4GI=";
+      hash = "sha256-0Cp76whEYtBdZS6GOnC+qqICGoqexX+v3KCFJmfaFAU=";
     };
   };
 in
