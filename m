From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urh: 2.9.8-unstable-2025-07-07 -> 2.9.8-unstable-2025-07-31
Date: Thu, 25 Sep 2025 14:19:25 +0000
Message-ID: <446047.patch.a3477bb2636e@nixpkgs.nixlore.dev>
In-Reply-To: <446047@nixpkgs.nixlore.dev>
References: <446047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446047/commits/a3477bb2636ea539f75cb09b82822dbe54fdefc7
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ur/urh/package.nix b/pkgs/by-name/ur/urh/package.nix
index e580ce2f5aff..24996203f532 100644
--- a/pkgs/by-name/ur/urh/package.nix
+++ b/pkgs/by-name/ur/urh/package.nix
@@ -19,14 +19,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "urh";
-  version = "2.9.8-unstable-2025-07-07";
+  version = "2.9.8-unstable-2025-07-31";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jopohl";
     repo = "urh";
-    rev = "9061187d326f39de126dd1b8cc943aa33c36ae8d";
-    hash = "sha256-MjgEa33geZ8Icn7H/Zxvux6rMnSOFcMuwG5n/5cwuMI=";
+    rev = "4979a5c94d7c0c728fa2ff3fda8f564e6ed6c7b4";
+    hash = "sha256-oLtMyk9szXiHSPzEzhG58FQ2HAG4JTAPhJvk2rfycAc=";
   };
 
   build-system = [ python3Packages.setuptools ];
