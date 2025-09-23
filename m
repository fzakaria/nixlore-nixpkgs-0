From: =?utf-8?q?Sim=C3=A3o_Gomes_Viana?= <devel@superboring.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: 0.11.1 -> 0.11.2
Date: Tue, 23 Sep 2025 22:10:55 +0000
Message-ID: <445650.patch.103dbb4ac431@nixpkgs.nixlore.dev>
In-Reply-To: <445650@nixpkgs.nixlore.dev>
References: <445650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445650/commits/103dbb4ac431fcebc7de8ef259891ae7278be43b
X-GitHub-Login: xdevs23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sst/opencode/releases/tag/v0.11.2
---
 pkgs/by-name/op/opencode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 974947571b84..d5de6d634b1f 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -22,12 +22,12 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "0.11.1";
+  version = "0.11.2";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a3NReKk6wZre5GXmNRuBLzM0MtkAmIGe4r+zcZH+G1A=";
+    hash = "sha256-kWVDNGJS7QraLSlLh+JDvggDmskhQ0lAlKLnlmaGyQU=";
   };
 
   tui = buildGoModule {
