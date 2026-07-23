From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] xonsh: add infinidoge as maintainer
Date: Thu, 23 Jul 2026 19:15:06 +0000
Message-ID: <544985.patch.a4dd0953ffe2@nixpkgs.nixlore.dev>
In-Reply-To: <544985@nixpkgs.nixlore.dev>
References: <544985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544985/commits/a4dd0953ffe2db9056287b657cf9edcf3aba08e6
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xonsh/unwrapped.nix                          | 5 ++++-
 pkgs/by-name/xo/xonsh/xontribs/xonsh-direnv/default.nix      | 5 ++++-
 pkgs/by-name/xo/xonsh/xontribs/xontrib-abbrevs/default.nix   | 5 ++++-
 pkgs/by-name/xo/xonsh/xontribs/xontrib-bashisms/default.nix  | 5 ++++-
 .../xo/xonsh/xontribs/xontrib-debug-tools/default.nix        | 5 ++++-
 .../xo/xonsh/xontribs/xontrib-distributed/default.nix        | 5 ++++-
 .../xo/xonsh/xontribs/xontrib-fish-completer/default.nix     | 5 ++++-
 pkgs/by-name/xo/xonsh/xontribs/xontrib-jedi/default.nix      | 5 ++++-
 pkgs/by-name/xo/xonsh/xontribs/xontrib-jupyter/default.nix   | 5 ++++-
 pkgs/by-name/xo/xonsh/xontribs/xontrib-vox/default.nix       | 5 ++++-
 .../xo/xonsh/xontribs/xontrib-whole-word-jumping/default.nix | 5 ++++-
 11 files changed, 44 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
index 1d4e0faad00c..b792f7b02adf 100644
--- a/pkgs/by-name/xo/xonsh/unwrapped.nix
+++ b/pkgs/by-name/xo/xonsh/unwrapped.nix
@@ -160,6 +160,9 @@ buildPythonPackage rec {
     changelog = "https://github.com/xonsh/xonsh/blob/${version}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     mainProgram = "xonsh";
-    maintainers = with lib.maintainers; [ samlukeyes123 ];
+    maintainers = with lib.maintainers; [
+      samlukeyes123
+      infinidoge
+    ];
   };
 }
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xonsh-direnv/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xonsh-direnv/default.nix
index 536e71569c02..13ee2965c2b2 100644
--- a/pkgs/by-name/xo/xonsh/xontribs/xonsh-direnv/default.nix
+++ b/pkgs/by-name/xo/xonsh/xontribs/xonsh-direnv/default.nix
@@ -35,6 +35,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/74th/xonsh-direnv/";
     changelog = "https://github.com/74th/xonsh-direnv/releases/tag/${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ greg ];
+    maintainers = with lib.maintainers; [
+      greg
+      infinidoge
+    ];
   };
 }
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-abbrevs/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-abbrevs/default.nix
index a0e652c68400..2f2b1b3e18f7 100644
--- a/pkgs/by-name/xo/xonsh/xontribs/xontrib-abbrevs/default.nix
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-abbrevs/default.nix
@@ -48,6 +48,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/xonsh/xontrib-abbrevs";
     changelog = "https://github.com/xonsh/xontrib-apprevs/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ greg ];
+    maintainers = with lib.maintainers; [
+      greg
+      infinidoge
+    ];
   };
 }
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-bashisms/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-bashisms/default.nix
index 9247a1f225a4..7d58dbe040bb 100644
--- a/pkgs/by-name/xo/xonsh/xontribs/xontrib-bashisms/default.nix
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-bashisms/default.nix
@@ -43,6 +43,9 @@ buildPythonPackage rec {
     description = "Bash-like interactive mode extensions for the xonsh shell";
     homepage = "https://github.com/xonsh/xontrib-bashisms";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ greg ];
+    maintainers = with lib.maintainers; [
+      greg
+      infinidoge
+    ];
   };
 }
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-debug-tools/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-debug-tools/default.nix
index dbe3e01a7961..f4a5cd83cf8d 100644
--- a/pkgs/by-name/xo/xonsh/xontribs/xontrib-debug-tools/default.nix
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-debug-tools/default.nix
@@ -43,6 +43,9 @@ buildPythonPackage rec {
     description = "Debug tools for xonsh shell";
     homepage = "https://github.com/xonsh/xontrib-debug-tools";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ greg ];
+    maintainers = with lib.maintainers; [
+      greg
+      infinidoge
+    ];
   };
 }
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-distributed/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-distributed/default.nix
index 7ae42069f366..4ea8be8e044d 100644
--- a/pkgs/by-name/xo/xonsh/xontribs/xontrib-distributed/default.nix
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-distributed/default.nix
@@ -51,6 +51,9 @@ buildPythonPackage rec {
     description = "Dask Distributed integration for Xonsh";
     homepage = "https://github.com/xonsh/xontrib-distributed";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ greg ];
+    maintainers = with lib.maintainers; [
+      greg
+      infinidoge
+    ];
   };
 }
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-fish-completer/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-fish-completer/default.nix
index d1c565e10f62..ff1f7fc9d232 100644
--- a/pkgs/by-name/xo/xonsh/xontribs/xontrib-fish-completer/default.nix
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-fish-completer/default.nix
@@ -40,6 +40,9 @@ buildPythonPackage rec {
     description = "Populate rich completions using fish and remove the default bash based completer";
     homepage = "https://github.com/xonsh/xontrib-fish-completer";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ greg ];
+    maintainers = with lib.maintainers; [
+      greg
+      infinidoge
+    ];
   };
 }
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-jedi/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-jedi/default.nix
index 349c2aab1e31..78a0fd70c2bc 100644
--- a/pkgs/by-name/xo/xonsh/xontribs/xontrib-jedi/default.nix
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-jedi/default.nix
@@ -54,6 +54,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/xonsh/xontrib-jedi";
     changelog = "https://github.com/xonsh/xontrib-jedi/releases/tag/${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ greg ];
+    maintainers = with lib.maintainers; [
+      greg
+      infinidoge
+    ];
   };
 }
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-jupyter/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-jupyter/default.nix
index d38a576b7212..b9bbc8c59a6d 100644
--- a/pkgs/by-name/xo/xonsh/xontribs/xontrib-jupyter/default.nix
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-jupyter/default.nix
@@ -48,6 +48,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/xonsh/xontrib-jupyter";
     changelog = "https://github.com/xonsh/xontrib-jupyter/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ greg ];
+    maintainers = with lib.maintainers; [
+      greg
+      infinidoge
+    ];
   };
 }
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-vox/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-vox/default.nix
index 9a191be8e5cf..a0a6dc4fd070 100644
--- a/pkgs/by-name/xo/xonsh/xontribs/xontrib-vox/default.nix
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-vox/default.nix
@@ -55,6 +55,9 @@ buildPythonPackage rec {
     description = "Python virtual environment manager for the xonsh shell";
     homepage = "https://github.com/xonsh/xontrib-vox";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ greg ];
+    maintainers = with lib.maintainers; [
+      greg
+      infinidoge
+    ];
   };
 }
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-whole-word-jumping/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-whole-word-jumping/default.nix
index 71e107ab6a26..a7bfc4c63b95 100644
--- a/pkgs/by-name/xo/xonsh/xontribs/xontrib-whole-word-jumping/default.nix
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-whole-word-jumping/default.nix
@@ -38,6 +38,9 @@ buildPythonPackage rec {
     description = "Additional keyboard navigation for interactive xonsh shells";
     homepage = "https://github.com/xonsh/xontrib-whole-word-jumping";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ greg ];
+    maintainers = with lib.maintainers; [
+      greg
+      infinidoge
+    ];
   };
 }
