From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyfirefly: 0.1.16 -> 0.1.17
Date: Wed, 04 Nov 2026 04:24:35 +0000
Message-ID: <582983.patch.50e84d9677c0@nixpkgs.nixlore.dev>
In-Reply-To: <582983@nixpkgs.nixlore.dev>
References: <582983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582983/commits/50e84d9677c0013532bf26b60a163c27765f6ec0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfirefly/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyfirefly/default.nix b/pkgs/development/python-modules/pyfirefly/default.nix
index 768b3a3b2dce..c991ced2360f 100644
--- a/pkgs/development/python-modules/pyfirefly/default.nix
+++ b/pkgs/development/python-modules/pyfirefly/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "pyfirefly";
-  version = "0.1.16";
+  version = "0.1.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erwindouna";
     repo = "pyfirefly";
     tag = "v${version}";
-    hash = "sha256-RrVjXhV42DBvmTcZMowmHXN5K4nZfKPT/CDbvf1tOAQ=";
+    hash = "sha256-JT9mJqkS8KVVtw3IhR72hYCQ5l1NHrA4tta2L0KMwpI=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
