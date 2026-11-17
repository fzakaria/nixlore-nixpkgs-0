From: "Anton Tetov Johansson" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] WIP: tests: add more verbosity
Date: Tue, 17 Nov 2026 10:06:05 +0000
Message-ID: <589439.patch.8906c0b34d77@nixpkgs.nixlore.dev>
In-Reply-To: <589439@nixpkgs.nixlore.dev>
References: <589439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589439/commits/8906c0b34d772ece9cf807135db660c7ec559464
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/compas/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/compas/default.nix b/pkgs/development/python-modules/compas/default.nix
index ccd64674bca1..3954caf553de 100644
--- a/pkgs/development/python-modules/compas/default.nix
+++ b/pkgs/development/python-modules/compas/default.nix
@@ -33,6 +33,11 @@ buildPythonPackage (finalAttrs: {
     pytest-mock
   ];
 
+  pytestFlags = [
+    "-vv"
+    "--tb=long"
+  ];
+
   disabledTests = [
     "test_xml_from_url"
     "test_open_file_url_image"
