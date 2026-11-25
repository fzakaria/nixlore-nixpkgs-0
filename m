From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] vscode-extensions.vadimcn.vscode-lldb: enable structuredAttrs for codelldb-launch
Date: Wed, 25 Nov 2026 11:36:52 +0000
Message-ID: <593007.patch.85adec919ab4@nixpkgs.nixlore.dev>
In-Reply-To: <593007@nixpkgs.nixlore.dev>
References: <593007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593007/commits/85adec919ab4e7a14c8660e694c31688e630f510
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/vadimcn.vscode-lldb/codelldb-launch.nix   | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/codelldb-launch.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/codelldb-launch.nix
index 1ad83bc6d4fc..858f2cb9d053 100644
--- a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/codelldb-launch.nix
+++ b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/codelldb-launch.nix
@@ -11,6 +11,8 @@ rustPlatform.buildRustPackage {
   pname = "${pname}-codelldb-launch";
   inherit version src cargoHash;
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeBinaryWrapper ];
 
   cargoBuildFlags = [
