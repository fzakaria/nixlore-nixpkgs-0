From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.majutsu: 0.6.0-unstable-2026-10-29 -> 0.7.0-unstable-2026-11-17
Date: Thu, 26 Nov 2026 00:53:28 +0000
Message-ID: <593369.patch.805f822d3f2e@nixpkgs.nixlore.dev>
In-Reply-To: <593369@nixpkgs.nixlore.dev>
References: <593369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593369/commits/805f822d3f2ee118e89e4980fccb992277d49c4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/majutsu/package.nix      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix
index e65aef8f6fbc..14f1846027cb 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix
@@ -11,13 +11,13 @@
 }:
 melpaBuild {
   pname = "majutsu";
-  version = "0.6.0-unstable-2026-10-29";
+  version = "0.7.0-unstable-2026-11-17";
 
   src = fetchFromGitHub {
     owner = "0WD0";
     repo = "majutsu";
-    rev = "a21d0a9905a0f68d1b969b1199611e13ae9f9c40";
-    hash = "sha256-H8U1y7XKfzefZtWFABvzPHFo3lXrItivneEp0R8xTM4=";
+    rev = "154ecea1812f71cf85ede346642297a22a5e1713";
+    hash = "sha256-xaDI/RQg2WhndOl7OSVNlR1YbbT1IR5XaLYV+ZgbHP4=";
   };
 
   packageRequires = [
