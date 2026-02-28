From: "BrokenC1oud" <jgbsxx20130315@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-extensions.rust-lang.rust-analyzer: 0.3.2593 -> 0.3.2803
Date: Sat, 28 Feb 2026 04:36:17 +0000
Message-ID: <495088.patch.82cdcd9d5a16@nixpkgs.nixlore.dev>
In-Reply-To: <495088@nixpkgs.nixlore.dev>
References: <495088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495088/commits/82cdcd9d5a16873ad426291a1c844ed69fff9171
X-GitHub-Login: BrokenC1oud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/rust-lang.rust-analyzer/default.nix     | 4 ++--
 .../vscode/extensions/rust-lang.rust-analyzer/version.txt     | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix b/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix
index a8b771567541..a6e782b15c3d 100644
--- a/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix
@@ -21,13 +21,13 @@ let
   # Use the plugin version as in vscode marketplace, updated by update script.
   inherit (vsix) version;
 
-  releaseTag = "2025-08-25";
+  releaseTag = "2026-02-16";
 
   src = fetchFromGitHub {
     owner = "rust-lang";
     repo = "rust-analyzer";
     tag = releaseTag;
-    hash = "sha256-apbJj2tsJkL2l+7Or9tJm1Mt5QPB6w/zIyDkCx8pfvk=";
+    hash = "sha256-1TZROjtryMzOJHgHhAUQUoAMnnWal231G7gM1pfNlK4=";
   };
 
   vsix = buildNpmPackage {
diff --git a/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/version.txt b/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/version.txt
index f421491429fe..03a7cc9eea54 100644
--- a/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/version.txt
+++ b/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/version.txt
@@ -1 +1 @@
-0.3.2593
+0.3.2803
