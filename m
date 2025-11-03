From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phel: 0.23.1 -> 0.26.0
Date: Mon, 03 Nov 2025 22:46:23 +0000
Message-ID: <458270.patch.faa7fb90698b@nixpkgs.nixlore.dev>
In-Reply-To: <458270@nixpkgs.nixlore.dev>
References: <458270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458270/commits/faa7fb90698b726ad08319a63e4363e7be0cef13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/phel/package.nix b/pkgs/by-name/ph/phel/package.nix
index 8a440d57ab02..77bfce09c738 100644
--- a/pkgs/by-name/ph/phel/package.nix
+++ b/pkgs/by-name/ph/phel/package.nix
@@ -7,16 +7,16 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "phel";
-  version = "0.23.1";
+  version = "0.26.0";
 
   src = fetchFromGitHub {
     owner = "phel-lang";
     repo = "phel-lang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-v/xRYzKCwF1kKDV00jK7Cwz3TupkNZVec/h2JnhVq4E=";
+    hash = "sha256-PaAttGw2wEPU2wI+5hgUrPIyad9kcTGenyZes8uZmyY=";
   };
 
-  vendorHash = "sha256-oABfUeL52XFKUui1tBuoyK2B7kBcYdLuVo4OllX07AQ=";
+  vendorHash = "sha256-PSMJhNAwWag+OFyeMzAAWMm79+mEu1ybOD75cM6nVng=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
