From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] napari: add requests module as dependency
Date: Tue, 09 Jun 2026 00:14:53 +0000
Message-ID: <529711.patch.27096a58408f@nixpkgs.nixlore.dev>
In-Reply-To: <529711@nixpkgs.nixlore.dev>
References: <529711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529711/commits/27096a58408f5a641855ed9ac759362f521be7d1
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/napari/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/napari/default.nix b/pkgs/development/python-modules/napari/default.nix
index 026a0cb3b56a..086b40be4b3b 100644
--- a/pkgs/development/python-modules/napari/default.nix
+++ b/pkgs/development/python-modules/napari/default.nix
@@ -32,6 +32,7 @@
   pydantic-settings,
   pyopengl,
   pyyaml,
+  requests,
   scikit-image,
   scipy,
   superqt,
@@ -105,6 +106,7 @@ buildPythonPackage (finalAttrs: {
     pydantic-settings
     pyopengl
     pyyaml
+    requests
     scikit-image
     scipy
     superqt
