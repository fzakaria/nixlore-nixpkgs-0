From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] napari: 0.7.0 -> 0.7.1a6
Date: Thu, 07 May 2026 05:57:18 +0000
Message-ID: <517549.patch.1263b93bd819@nixpkgs.nixlore.dev>
In-Reply-To: <517549@nixpkgs.nixlore.dev>
References: <517549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517549/commits/1263b93bd8192faa011fd5c05c2d6090d9262785
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/napari/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/napari/default.nix b/pkgs/development/python-modules/napari/default.nix
index 026a0cb3b56a..80cf5217385c 100644
--- a/pkgs/development/python-modules/napari/default.nix
+++ b/pkgs/development/python-modules/napari/default.nix
@@ -57,14 +57,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "napari";
-  version = "0.7.0";
+  version = "0.7.1a6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "napari";
     repo = "napari";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fDt9n4+yQcA03IO7sMhcpiP3TfOWfyvbCjY7ImEj+Qg=";
+    hash = "sha256-WHIPNq3tjYRqCX8w4D7x0b5OTewBpVM91qRAXuC6WlM=";
   };
 
   postPatch = ''
