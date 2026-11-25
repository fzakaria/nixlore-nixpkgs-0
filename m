From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] vscode-extensions.vadimcn.vscode-lldb: enable structuredAttrs and strictDeps
Date: Wed, 25 Nov 2026 11:36:56 +0000
Message-ID: <593007.patch.fa6555140f01@nixpkgs.nixlore.dev>
In-Reply-To: <593007@nixpkgs.nixlore.dev>
References: <593007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593007/commits/fa6555140f014670f83c374ccced9f7364961897
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/vadimcn.vscode-lldb/default.nix  | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
index 7523d64c9ea6..4b54d4d97fb3 100644
--- a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
@@ -105,6 +105,9 @@ stdenv.mkDerivation {
     vscodeExtName
     ;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   installPrefix = "share/vscode/extensions/${vscodeExtUniqueId}";
 
   nativeBuildInputs = [
