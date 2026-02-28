From: "BrokenC1oud" <jgbsxx20130315@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.rust-lang.rust-analyzer: update npm package hash
Date: Sat, 28 Feb 2026 04:36:18 +0000
Message-ID: <495088.patch.506be207e005@nixpkgs.nixlore.dev>
In-Reply-To: <495088@nixpkgs.nixlore.dev>
References: <495088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495088/commits/506be207e005bee80079ae867dc3b8bb024f52a7
X-GitHub-Login: BrokenC1oud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/rust-lang.rust-analyzer/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix b/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix
index a6e782b15c3d..cc47b9f8ecd6 100644
--- a/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix
@@ -35,7 +35,7 @@ let
     name = "${pname}-${version}.vsix";
     version = lib.trim (lib.readFile ./version.txt);
     src = "${src}/editors/code";
-    npmDepsHash = "sha256-fV4Z3jj+v56A7wbIEYhVAPVuAMqMds5xSe3OetWAsbw=";
+    npmDepsHash = "sha256-rg4ARGB9NzI8rxEOONWq+mwSG9hd3yyFRhOUomMLN6w=";
     buildInputs = [
       pkgsBuildBuild.libsecret
     ];
