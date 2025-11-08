From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.el-easydraw: 1.2.0-unstable-2025-02-21 -> 1.2.0-unstable-2025-05-23
Date: Sat, 08 Nov 2025 19:24:25 +0000
Message-ID: <459846.patch.31c183b44f9d@nixpkgs.nixlore.dev>
In-Reply-To: <459846@nixpkgs.nixlore.dev>
References: <459846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459846/commits/31c183b44f9da678be888bb60f2e294c350f48c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/el-easydraw/package.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix
index 211aaf2df4be..c5a797ec4ad4 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix
@@ -8,13 +8,13 @@
 
 melpaBuild {
   pname = "edraw";
-  version = "1.2.0-unstable-2025-02-21";
+  version = "1.2.0-unstable-2025-05-23";
 
   src = fetchFromGitHub {
     owner = "misohena";
     repo = "el-easydraw";
-    rev = "f6b0f43138693b73cb65327d28bd2a4ee1b6caa7";
-    hash = "sha256-IU+DMw8q1Si3CJ4FhJVkaRsjkh1Oc3psmbzdUgh0YMI=";
+    rev = "8007f50c1c1734325c47939904f486753c7dd8ee";
+    hash = "sha256-YESpl+gSSC1eIOEQ8QevfTZ0Ar9wO4pzC12wVmDpDOA=";
   };
 
   propagatedUserEnvPkgs = [ gzip ];
