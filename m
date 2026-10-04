From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.drf-spectacular-sidecar: 2026.9.1 -> 2026.10.1
Date: Sun, 04 Oct 2026 04:36:38 +0000
Message-ID: <570056.patch.11b5f7a52406@nixpkgs.nixlore.dev>
In-Reply-To: <570056@nixpkgs.nixlore.dev>
References: <570056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570056/commits/11b5f7a524064ebdcb7976c02fe737783bc839ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/drf-spectacular-sidecar/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/drf-spectacular-sidecar/default.nix b/pkgs/development/python-modules/drf-spectacular-sidecar/default.nix
index 89ce29b5274a..04fda9efec74 100644
--- a/pkgs/development/python-modules/drf-spectacular-sidecar/default.nix
+++ b/pkgs/development/python-modules/drf-spectacular-sidecar/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "drf-spectacular-sidecar";
-  version = "2026.9.1";
+  version = "2026.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tfranzel";
     repo = "drf-spectacular-sidecar";
     tag = finalAttrs.version;
-    hash = "sha256-fjrXNUR2IyMrK2ZmaxbSkjCSfoIr82x6y83OxZQFD4k=";
+    hash = "sha256-e5EQBmUmurUxmwFp4a2lRw3DBIAPyiIaETtRakZpSyY=";
   };
 
   build-system = [ setuptools ];
