From: "Shun Ueda" <git@shunueda.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.majutsu: 0.6.0-unstable-2026-09-14 -> 0.6.0-unstable-2026-10-29
Date: Tue, 03 Nov 2026 01:56:29 +0000
Message-ID: <582512.patch.b9c8023c4b93@nixpkgs.nixlore.dev>
In-Reply-To: <582512@nixpkgs.nixlore.dev>
References: <582512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582512/commits/b9c8023c4b93d4594ff9aff2b28b3544676a394d
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/majutsu/package.nix      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix
index c26dab6624d8..e65aef8f6fbc 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix
@@ -11,13 +11,13 @@
 }:
 melpaBuild {
   pname = "majutsu";
-  version = "0.6.0-unstable-2026-09-14";
+  version = "0.6.0-unstable-2026-10-29";
 
   src = fetchFromGitHub {
     owner = "0WD0";
     repo = "majutsu";
-    rev = "0fdb3c2b3ab826724949cd2cc714f2eff32ec152";
-    hash = "sha256-4K5pSnSTh1GpdcQMPkhUouQQ3JM8vR22yBOBgPPo7vI=";
+    rev = "a21d0a9905a0f68d1b969b1199611e13ae9f9c40";
+    hash = "sha256-H8U1y7XKfzefZtWFABvzPHFo3lXrItivneEp0R8xTM4=";
   };
 
   packageRequires = [
