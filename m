From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] emacsPackages.manualPackages.eaf-pyqterminal: 0-unstable-2025-05-05 -> 0-unstable-2025-10-19
Date: Sat, 06 Dec 2025 11:27:52 +0000
Message-ID: <468382.patch.3cd9f831a6c4@nixpkgs.nixlore.dev>
In-Reply-To: <468382@nixpkgs.nixlore.dev>
References: <468382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468382/commits/3cd9f831a6c4e1bdf67f1b75c16e7ad6fc13262b
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/eaf-pyqterminal/package.nix             | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-pyqterminal/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-pyqterminal/package.nix
index d60787854748..549973d63631 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-pyqterminal/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-pyqterminal/package.nix
@@ -10,13 +10,13 @@
 melpaBuild {
 
   pname = "eaf-pyqterminal";
-  version = "0-unstable-2025-05-05";
+  version = "0-unstable-2025-10-19";
 
   src = fetchFromGitHub {
     owner = "mumu-lhl";
     repo = "eaf-pyqterminal";
-    rev = "db947f136660adc4c3883b332f4465af82e4c9da";
-    hash = "sha256-0BH29XvBzJPgJBFSKHiKSLo/dpj5rixg7+u+LDpB5+U=";
+    rev = "37b7b2afbdd47c89d85ff6e3412e1dc6c555ab50";
+    hash = "sha256-+RVA+UM473eTPrsX3TpUrzPx8UY5gAgIkMl0CB/iBTw=";
   };
 
   files = ''
