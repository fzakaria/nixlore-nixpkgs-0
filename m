From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] vscode-extensions.vadimcn.vscode-lldb: enable structuredAttrs for codelldb-types
Date: Wed, 25 Nov 2026 11:36:53 +0000
Message-ID: <593007.patch.613c38560992@nixpkgs.nixlore.dev>
In-Reply-To: <593007@nixpkgs.nixlore.dev>
References: <593007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593007/commits/613c38560992ef5e1983c315934cb1140621bb0f
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/vadimcn.vscode-lldb/codelldb-types.nix    | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/codelldb-types.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/codelldb-types.nix
index 2527acd7fb16..50137edc34e0 100644
--- a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/codelldb-types.nix
+++ b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/codelldb-types.nix
@@ -11,6 +11,8 @@ rustPlatform.buildRustPackage {
   pname = "${pname}-codelldb-types";
   inherit version src cargoHash;
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
   cargoBuildFlags = [
