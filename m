From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] emacsPackages.manualPackages.eaf-map: 0-unstable-2025-07-04 -> 0-unstable-2025-07-26
Date: Sat, 06 Dec 2025 11:27:51 +0000
Message-ID: <468382.patch.a5267dddf42a@nixpkgs.nixlore.dev>
In-Reply-To: <468382@nixpkgs.nixlore.dev>
References: <468382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468382/commits/a5267dddf42a67081a1679d62733ca3915545c0d
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/eaf-map/package.nix      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-map/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-map/package.nix
index e0f38b15c604..076fde35fddd 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-map/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-map/package.nix
@@ -14,13 +14,13 @@
 melpaBuild (finalAttrs: {
 
   pname = "eaf-map";
-  version = "0-unstable-2025-07-04";
+  version = "0-unstable-2025-07-26";
 
   src = fetchFromGitHub {
     owner = "emacs-eaf";
     repo = "eaf-map";
-    rev = "667865a9422ec71e3518833e1a13806d4f03adfb";
-    hash = "sha256-UgHIzYu/K1NzTDvUn2JkEmiyDEBT9JDmlvp6xG7Nv5k=";
+    rev = "8bec6ab7c1194491ffccbeeec45451d8dc6fb405";
+    hash = "sha256-rwtC4CAOTNmR8sH6P4mKyON65yNYWMBYImQkBGZH0Qs=";
   };
 
   env.npmDeps = fetchNpmDeps {
