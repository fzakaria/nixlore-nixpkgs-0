From: "Ludovic Ortega" <ludovic.ortega@adminafk.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm-vs-code-extensions.lldb-dap: fix typo in downloadPage url
Date: Fri, 12 Dec 2025 16:41:46 +0000
Message-ID: <470189.patch.78a9aa595051@nixpkgs.nixlore.dev>
In-Reply-To: <470189@nixpkgs.nixlore.dev>
References: <470189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470189/commits/78a9aa59505176730f4582b8ded53fe7b329f6c4
X-GitHub-Login: M0NsTeRRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ludovic Ortega <ludovic.ortega@adminafk.fr>
---
 .../extensions/llvm-vs-code-extensions.lldb-dap/default.nix     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/llvm-vs-code-extensions.lldb-dap/default.nix b/pkgs/applications/editors/vscode/extensions/llvm-vs-code-extensions.lldb-dap/default.nix
index 464d5941db35..5b69faed8bba 100644
--- a/pkgs/applications/editors/vscode/extensions/llvm-vs-code-extensions.lldb-dap/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/llvm-vs-code-extensions.lldb-dap/default.nix
@@ -10,7 +10,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
 
   meta = {
     description = "Debugging with LLDB in Visual Studio Code";
-    downloadPage = "hhttps://marketplace.visualstudio.com/items?itemName=llvm-vs-code-extensions.lldb-dap";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=llvm-vs-code-extensions.lldb-dap";
     homepage = "https://github.com/llvm/llvm-project";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.m0nsterrr ];
