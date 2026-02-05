From: "Stepan Venclik" <stepan@venclik.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python3Packages.nexusformat: add missing dependencies
Date: Thu, 05 Feb 2026 16:51:35 +0000
Message-ID: <487343.patch.33ffb7c66bca@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/33ffb7c66bca3d233a0534c654def3669f9bb44b
X-GitHub-Login: wentasah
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
