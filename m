From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] emacsPackages.manualPackages.emacs-application-framework: 0-unstable-2025-08-22 -> 0-unstable-2025-08-29
Date: Sat, 06 Dec 2025 11:27:55 +0000
Message-ID: <468382.patch.f439ad871984@nixpkgs.nixlore.dev>
In-Reply-To: <468382@nixpkgs.nixlore.dev>
References: <468382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468382/commits/f439ad871984d95abd3fa8c94ff4a2970b6384f8
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/emacs-application-framework/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/package.nix
index 09acf5c1c472..c8b77a01f25a 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/package.nix
@@ -54,13 +54,13 @@ in
 melpaBuild (finalAttrs: {
 
   pname = "eaf";
-  version = "0-unstable-2025-08-22";
+  version = "0-unstable-2025-08-29";
 
   src = fetchFromGitHub {
     owner = "emacs-eaf";
     repo = "emacs-application-framework";
-    rev = "dc5f6e7fa21a15b5e05c7722c2b8f32158aeab82";
-    hash = "sha256-wWC5Ma9p/k0GLcGpPn7NO0KqkIXmEbaQc7TJ2ImMIr4=";
+    rev = "ada92215ad864c2d142feb6ad6e1127e90bce668";
+    hash = "sha256-on+cIZW+lV+J4FwPq5HH2C6FPOHRq4+BU+e0shM1l4E=";
   };
 
   packageRequires = [
