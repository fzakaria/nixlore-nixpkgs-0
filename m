From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.el-easydraw: 1.2.0-unstable-2025-05-23 -> 1.3.0-unstable-2025-12-22
Date: Thu, 11 Dec 2025 23:52:09 +0000
Message-ID: <470015.patch.2e02ed3b14ad@nixpkgs.nixlore.dev>
In-Reply-To: <470015@nixpkgs.nixlore.dev>
References: <470015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470015/commits/2e02ed3b14ad6bec36a83267991c235fd7252fbe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/el-easydraw/package.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix
index c5a797ec4ad4..11ffd5561a39 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix
@@ -8,13 +8,13 @@
 
 melpaBuild {
   pname = "edraw";
-  version = "1.2.0-unstable-2025-05-23";
+  version = "1.3.0-unstable-2025-12-22";
 
   src = fetchFromGitHub {
     owner = "misohena";
     repo = "el-easydraw";
-    rev = "8007f50c1c1734325c47939904f486753c7dd8ee";
-    hash = "sha256-YESpl+gSSC1eIOEQ8QevfTZ0Ar9wO4pzC12wVmDpDOA=";
+    rev = "1caace5c9b25b659d64f96c0c44015a9514e960f";
+    hash = "sha256-TS/1B5Myi8dVMTvOfyvcORGz0GWBYVAqZm9rFNLAGlI=";
   };
 
   propagatedUserEnvPkgs = [ gzip ];
