From: "Stepan Venclik" <stepan@venclik.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nexusformat: add missing dependencies
Date: Sat, 05 Dec 2026 16:55:25 +0000
Message-ID: <598020.patch.33ffb7c66bca@nixpkgs.nixlore.dev>
In-Reply-To: <598020@nixpkgs.nixlore.dev>
References: <598020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598020/commits/33ffb7c66bca3d233a0534c654def3669f9bb44b
X-GitHub-Login: oberth-effect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nexusformat/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/nexusformat/default.nix b/pkgs/development/python-modules/nexusformat/default.nix
index 8c38ab35cb2d..1994881905f9 100644
--- a/pkgs/development/python-modules/nexusformat/default.nix
+++ b/pkgs/development/python-modules/nexusformat/default.nix
@@ -8,6 +8,8 @@
   hdf5plugin,
   lxml,
   numpy,
+  packaging,
+  pygments,
   pytestCheckHook,
   python-dateutil,
   scipy,
@@ -39,6 +41,8 @@ buildPythonPackage (finalAttrs: {
     hdf5plugin
     lxml
     numpy
+    packaging
+    pygments
     python-dateutil
     scipy
   ];
