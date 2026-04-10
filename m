From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] giff: 1.1.0 -> 1.2.0
Date: Fri, 10 Apr 2026 15:15:35 +0000
Message-ID: <508644.patch.4a40583d7336@nixpkgs.nixlore.dev>
In-Reply-To: <508644@nixpkgs.nixlore.dev>
References: <508644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508644/commits/4a40583d7336dbb0f84c431e75351e4d2c536892
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/gi/giff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/giff/package.nix b/pkgs/by-name/gi/giff/package.nix
index d473675a9bd9..6202ef31e93d 100644
--- a/pkgs/by-name/gi/giff/package.nix
+++ b/pkgs/by-name/gi/giff/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "giff";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "bahdotsh";
     repo = "giff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oBZp0+tAYuAcj5vNXs2phW85Y+67WnH2CJiZ7cNpWpE=";
+    hash = "sha256-ESmURQ7MAJ/Sv6ISdh+WF/XVtsGUTCRc7DzDwqBuXCM=";
   };
 
-  cargoHash = "sha256-IjXdWp5LdxIxfj2NL1EdxGh29L8Q/ExqX8yNHFStT1M=";
+  cargoHash = "sha256-094QMCEI4ShTqlfYZUxCUUd/Fx9kmATHKuJPKqGxw7s=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
