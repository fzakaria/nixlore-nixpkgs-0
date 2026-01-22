From: "Grant DeFayette" <grant@cavebatsofware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.anthropic.claude-code: bump version and hash values
Date: Thu, 22 Jan 2026 22:11:39 +0000
Message-ID: <482821.patch.0bb09f90f192@nixpkgs.nixlore.dev>
In-Reply-To: <482821@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821/commits/0bb09f90f1925ce59f21379886b91832981520c0
X-GitHub-Login: cavebatsofware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates hash values to reflect new version 2.1.170 of the Anthropic Claude Code VSCode extension. Adds signature hash for verification.

Introduces signatureHash fields across all platform architectures to enable cryptographic verification of downloaded extensions, ensuring extension integrity and authenticity from the marketplace
---
 .../vscode/extensions/anthropic.claude-code/default.nix       | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index 971469cf6dca..522a0416bed9 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -23,18 +23,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
         "x86_64-linux" = {
           arch = "linux-x64";
           hash = "sha256-792UABRtJEpG4ipQsoiN1lkGeaNqHyg69Sv3g26BZBA=";
+          signatureHash = "sha256-nEF9JKIyuJOo1porjjdupLUwOOTUxgcEzZNNVLRNBPQ=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
           hash = "sha256-NDiCBtQ/BWPPOAbDs/ACZ68at0gAqJJMPBLCsILnBho=";
+          signatureHash = "sha256-wNl2Zli7QaXBI9j2Ec/ue5vLlQe3TGZCkVmQSIxa4Kw=";
         };
         "x86_64-darwin" = {
           arch = "darwin-x64";
           hash = "sha256-j81bcYqopNTAO/faiugARwAaVZ8s+1Atf8oHDTS8fR4=";
+          signatureHash = "sha256-r7puhlgKwooRUg1+Mj+Efp1CPwHrxeBprCwEL4obYQs=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
           hash = "sha256-Y6M110iwzKdzJoHb6zEKWyR4NyxyQtuvNJ4ucOrUYdY=";
+          signatureHash = "sha256-GGbiWtyeW+vDVx/7hyDk4LJ5iJTnv2HZK3MvDqCmCJs=";
         };
       };
     in
