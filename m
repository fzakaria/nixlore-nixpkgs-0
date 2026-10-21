From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop dzabraev
Date: Wed, 21 Oct 2026 22:11:49 +0000
Message-ID: <577058.patch.d9dcd548f088@nixpkgs.nixlore.dev>
In-Reply-To: <577058@nixpkgs.nixlore.dev>
References: <577058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577058/commits/d9dcd548f08858bbb5fab8aa2cd6a5dacd64b358
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2018, see https://github.com/NixOS/nixpkgs/issues/576595

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix                             | 6 ------
 pkgs/development/python-modules/diff-cover/default.nix      | 2 +-
 .../development/python-modules/jinja2-pluralize/default.nix | 2 +-
 pkgs/development/python-modules/pydocstyle/default.nix      | 2 +-
 pkgs/development/python-modules/pysigset/default.nix        | 2 +-
 5 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d4e4ca3aa64c..85afd2a19c03 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8091,12 +8091,6 @@
     githubId = 399312;
     name = "Vladyslav M.";
   };
-  dzabraev = {
-    email = "dzabraew@gmail.com";
-    github = "dzabraev";
-    githubId = 15128988;
-    name = "Maksim Dzabraev";
-  };
   dzervas = {
     name = "Dimitris Zervas";
     email = "dzervas@dzervas.gr";
diff --git a/pkgs/development/python-modules/diff-cover/default.nix b/pkgs/development/python-modules/diff-cover/default.nix
index 56c4c4e0d005..4036736c47e8 100644
--- a/pkgs/development/python-modules/diff-cover/default.nix
+++ b/pkgs/development/python-modules/diff-cover/default.nix
@@ -56,7 +56,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/Bachmann1234/diff-cover";
     changelog = "https://github.com/Bachmann1234/diff_cover/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dzabraev ];
+    maintainers = [ ];
     mainProgram = "diff-cover";
   };
 }
diff --git a/pkgs/development/python-modules/jinja2-pluralize/default.nix b/pkgs/development/python-modules/jinja2-pluralize/default.nix
index 18d58b208c7b..737c6aa71128 100644
--- a/pkgs/development/python-modules/jinja2-pluralize/default.nix
+++ b/pkgs/development/python-modules/jinja2-pluralize/default.nix
@@ -31,6 +31,6 @@ buildPythonPackage (finalAttrs: {
     description = "Jinja2 pluralize filters";
     homepage = "https://github.com/audreyr/jinja2_pluralize";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ dzabraev ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/python-modules/pydocstyle/default.nix b/pkgs/development/python-modules/pydocstyle/default.nix
index ae631517be94..2155a8fa03eb 100644
--- a/pkgs/development/python-modules/pydocstyle/default.nix
+++ b/pkgs/development/python-modules/pydocstyle/default.nix
@@ -53,6 +53,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/PyCQA/pydocstyle";
     changelog = "https://github.com/PyCQA/pydocstyle/blob/${version}/docs/release_notes.rst";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dzabraev ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pysigset/default.nix b/pkgs/development/python-modules/pysigset/default.nix
index b89f5cc3f3b5..ba7a64922d7f 100644
--- a/pkgs/development/python-modules/pysigset/default.nix
+++ b/pkgs/development/python-modules/pysigset/default.nix
@@ -18,6 +18,6 @@ buildPythonPackage rec {
     description = "Provides access to sigprocmask(2) and friends and convenience wrappers to python application developers wanting to SIG_BLOCK and SIG_UNBLOCK signals";
     homepage = "https://github.com/ossobv/pysigset";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ dzabraev ];
+    maintainers = [ ];
   };
 }
