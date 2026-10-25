From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-embed-file-plugin: fix build
Date: Sun, 25 Oct 2026 22:19:12 +0000
Message-ID: <578996.patch.fbbb8a55d9ac@nixpkgs.nixlore.dev>
In-Reply-To: <578996@nixpkgs.nixlore.dev>
References: <578996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578996/commits/fbbb8a55d9acd679c2aea0a77ddb0568b032847d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mkdocs-embed-file-plugin/default.nix        | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-embed-file-plugin/default.nix b/pkgs/development/python-modules/mkdocs-embed-file-plugin/default.nix
index 29170ba734d4..4d7ce6705f38 100644
--- a/pkgs/development/python-modules/mkdocs-embed-file-plugin/default.nix
+++ b/pkgs/development/python-modules/mkdocs-embed-file-plugin/default.nix
@@ -10,7 +10,6 @@
   mkdocs-callouts,
   mkdocs-custom-tags-attributes,
   pymdown-extensions,
-  pyprojectVersionPatchHook,
   python-frontmatter,
   ruamel-yaml,
   setuptools,
@@ -37,8 +36,6 @@ buildPythonPackage (finalAttrs: {
     hatchling
   ];
 
-  nativeBuildInputs = [ pyprojectVersionPatchHook ];
-
   dependencies = [
     beautifulsoup4
     markdown
