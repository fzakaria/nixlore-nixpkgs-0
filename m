From: "Rohan Datar" <me@rohandatar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacs.pkgs.ghostel: add rohan-datar as maintainer
Date: Sun, 05 Jul 2026 18:45:20 +0000
Message-ID: <538747.patch.25b073030953@nixpkgs.nixlore.dev>
In-Reply-To: <538747@nixpkgs.nixlore.dev>
References: <538747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538747/commits/25b0730309532b54a2c5414e3ee1ca4d87a01413
X-GitHub-Login: rohan-datar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/ghostel/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
index 22ff6038d4c8..d099fc1a9e5d 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
@@ -77,7 +77,10 @@ melpaBuild {
   meta = {
     homepage = "https://github.com/dakra/ghostel";
     description = "Terminal emulator powered by libghostty";
-    maintainers = with lib.maintainers; [ vonfry ];
+    maintainers = with lib.maintainers; [
+      rohan-datar
+      vonfry
+    ];
     license = lib.licenses.gpl3Plus;
   };
 }
