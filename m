From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vscode-extensions.vadimcn.vscode-lldb: enable structuredAttrs for node_deps
Date: Wed, 25 Nov 2026 11:36:54 +0000
Message-ID: <593007.patch.6a296da8df09@nixpkgs.nixlore.dev>
In-Reply-To: <593007@nixpkgs.nixlore.dev>
References: <593007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593007/commits/6a296da8df090d29b21956680acde3522de23c89
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/vadimcn.vscode-lldb/node_deps.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/node_deps.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/node_deps.nix
index a81e42ca3349..96549b36e4b0 100644
--- a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/node_deps.nix
+++ b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/node_deps.nix
@@ -16,6 +16,8 @@ buildNpmPackage {
   pname = "${pname}-node-deps";
   inherit version src;
 
+  __structuredAttrs = true;
+
   npmDepsHash = "sha256-TCeIBrlsNuphW2gVsX97+Wu1lOG5gDwS7559YA1d10M=";
 
   nativeBuildInputs = [
