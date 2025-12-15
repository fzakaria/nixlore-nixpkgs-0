From: "Jasi" <jawsi@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacsPackages.elpaca: add normalcea as maintainer
Date: Mon, 15 Dec 2025 02:16:45 +0000
Message-ID: <470901.patch.7dc4c62ebd76@nixpkgs.nixlore.dev>
In-Reply-To: <470901@nixpkgs.nixlore.dev>
References: <470901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470901/commits/7dc4c62ebd76aa5a771fdf82ed49138e3fd9cfda
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/elpaca/default.nix  | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
index 478fe166650f..c19d0f6b8a21 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
@@ -25,6 +25,9 @@ melpaBuild {
     homepage = "https://github.com/progfolio/elpaca";
     description = "Elisp package manager";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ abhisheksingh0x558 ];
+    maintainers = with lib.maintainers; [
+      abhisheksingh0x558
+      normalcea
+    ];
   };
 }
