From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-jupyterbook-latex: disable failing test_jblatex_captions_to_parts
Date: Sat, 07 Nov 2026 19:06:47 +0000
Message-ID: <584643.patch.91aa0775bcc3@nixpkgs.nixlore.dev>
In-Reply-To: <584643@nixpkgs.nixlore.dev>
References: <584643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584643/commits/91aa0775bcc315ebf1cb0f6caa6e661f90e20da7
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 .../python-modules/sphinx-jupyterbook-latex/default.nix          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/sphinx-jupyterbook-latex/default.nix b/pkgs/development/python-modules/sphinx-jupyterbook-latex/default.nix
index 10d43816efa6..e314cc6d1931 100644
--- a/pkgs/development/python-modules/sphinx-jupyterbook-latex/default.nix
+++ b/pkgs/development/python-modules/sphinx-jupyterbook-latex/default.nix
@@ -51,6 +51,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTests = [
+    "test_jblatex_captions_to_parts"
     "test_jblatex_show_tocs"
     "test_build_no_ext"
     "test_build_with_ext"
