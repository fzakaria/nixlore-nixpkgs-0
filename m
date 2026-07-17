From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irtt: 0.9.1 -> 0.9.2
Date: Fri, 17 Jul 2026 14:16:08 +0000
Message-ID: <542965.patch.e20ef60d7300@nixpkgs.nixlore.dev>
In-Reply-To: <542965@nixpkgs.nixlore.dev>
References: <542965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542965/commits/e20ef60d730054a46b3e12cfb292e3e7d9ddca90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irtt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ir/irtt/package.nix b/pkgs/by-name/ir/irtt/package.nix
index 57db607f8ded..e3bda038af9c 100644
--- a/pkgs/by-name/ir/irtt/package.nix
+++ b/pkgs/by-name/ir/irtt/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "irtt";
-  version = "0.9.1";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "heistp";
     repo = "irtt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b0Od/KWV408PP/rPtqMr+lTyPXlxigLEU2/by6gjfxg=";
+    hash = "sha256-22ibxq78pt9pHq58jowMo0nENFy39ZSl/oBw9/F7vAc=";
   };
 
-  vendorHash = "sha256-Mxdvb1d44dag1/jKjSVAzqYBed/lylyamgwQwj9THl4=";
+  vendorHash = "sha256-du6PXKBrb3qrvD6rBFWfY3pK2gVu7/nvvom5mHs+JJs=";
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
   doInstallCheck = true;
