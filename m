From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.posit.air-vscode: 0.30.0 -> 0.32.0
Date: Thu, 05 Nov 2026 14:43:19 +0000
Message-ID: <583642.patch.375f96c22465@nixpkgs.nixlore.dev>
In-Reply-To: <583642@nixpkgs.nixlore.dev>
References: <583642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583642/commits/375f96c224650d86158147adefa0a66162f0fa7a
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://marketplace.visualstudio.com/items/Posit.air-vscode/changelog#user-content-0.32.0
---
 .../editors/vscode/extensions/posit.air-vscode/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/posit.air-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/posit.air-vscode/default.nix
index 9f43db72a7ab..e44a030b540b 100644
--- a/pkgs/applications/editors/vscode/extensions/posit.air-vscode/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/posit.air-vscode/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "air-vscode";
     publisher = "posit";
-    version = "0.30.0";
-    hash = "sha256-RAyXl111qODYMN0CiN/F+i6O3W0MvKdoV8Ap4dDzdsA=";
+    version = "0.32.0";
+    hash = "sha256-T4EIe4ii/tBwJk84f6SiRVoXae95jlFCm31H3yx/CLM=";
   };
   patchPhase = ''
     runHook prePatch
