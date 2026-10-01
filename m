From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.posit.air-vscode: 0.28.0 -> 0.30.0
Date: Thu, 01 Oct 2026 14:35:12 +0000
Message-ID: <569049.patch.ba42d582fa27@nixpkgs.nixlore.dev>
In-Reply-To: <569049@nixpkgs.nixlore.dev>
References: <569049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569049/commits/ba42d582fa27d0b1a185bb84bc6571f804c4445f
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://marketplace.visualstudio.com/items/Posit.air-vscode/changelog
---
 .../editors/vscode/extensions/posit.air-vscode/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/posit.air-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/posit.air-vscode/default.nix
index 97e1f8b6b0e8..9f43db72a7ab 100644
--- a/pkgs/applications/editors/vscode/extensions/posit.air-vscode/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/posit.air-vscode/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "air-vscode";
     publisher = "posit";
-    version = "0.28.0";
-    hash = "sha256-/B5Qzbndk4l+PyEWlODfIOkBPSVrh6Qi3gFrNmUjykE=";
+    version = "0.30.0";
+    hash = "sha256-RAyXl111qODYMN0CiN/F+i6O3W0MvKdoV8Ap4dDzdsA=";
   };
   patchPhase = ''
     runHook prePatch
