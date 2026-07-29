From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs.pkgs.ghostel: 0.47 -> 0.48
Date: Wed, 29 Jul 2026 18:34:58 +0000
Message-ID: <547165.patch.c7699f754263@nixpkgs.nixlore.dev>
In-Reply-To: <547165@nixpkgs.nixlore.dev>
References: <547165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547165/commits/c7699f75426310612dc8e99770249ae96b9f8641
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dakra/ghostel/releases/tag/v0.48.0

zigDeps were not updated on this release.
---
 .../emacs/elisp-packages/manual-packages/ghostel/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
index 1e75beed8cd3..91d7269be058 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
@@ -58,13 +58,13 @@ in
 melpaBuild (finalAttrs: {
   pname = "ghostel";
 
-  version = "0.47.0";
+  version = "0.48.0";
 
   src = fetchFromGitHub {
     owner = "dakra";
     repo = "ghostel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/58tIIzE+5an5Iv5DgFpeKWoM6hq9idf1LhP2iFYv9w=";
+    hash = "sha256-upIcL4wf2zAc3/3QeERF619nSDml2wEZCOl6/XOaT3E=";
   };
 
   # this can be put into mkModule, but we put it here to ease user overrideAttrs
