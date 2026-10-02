From: "Anton Tetov Johansson" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.majutsu: 0.6.0-unstable-2026-07-23 -> 0.6.0-unstable-2026-09-14
Date: Fri, 02 Oct 2026 09:46:26 +0000
Message-ID: <569381.patch.c5208ecc9e07@nixpkgs.nixlore.dev>
In-Reply-To: <569381@nixpkgs.nixlore.dev>
References: <569381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569381/commits/c5208ecc9e07f947120c2404d71118cfb2f97153
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/majutsu/package.nix      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix
index a32bb7980fd5..c26dab6624d8 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix
@@ -11,13 +11,13 @@
 }:
 melpaBuild {
   pname = "majutsu";
-  version = "0.6.0-unstable-2026-07-23";
+  version = "0.6.0-unstable-2026-09-14";
 
   src = fetchFromGitHub {
     owner = "0WD0";
     repo = "majutsu";
-    rev = "8eaf8cb4db2f0737d0a131ef8b61ce6393660369";
-    hash = "sha256-QqvzRfqWa4Ql7bpuShqHmXzXJCu1VU8ObnImiK7ZyvE=";
+    rev = "0fdb3c2b3ab826724949cd2cc714f2eff32ec152";
+    hash = "sha256-4K5pSnSTh1GpdcQMPkhUouQQ3JM8vR22yBOBgPPo7vI=";
   };
 
   packageRequires = [
