From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.wgpu: 0.32.0 -> 0.33.0
Date: Wed, 11 Nov 2026 22:24:29 +0000
Message-ID: <586942.patch.a3f93d281ff2@nixpkgs.nixlore.dev>
In-Reply-To: <586942@nixpkgs.nixlore.dev>
References: <586942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586942/commits/a3f93d281ff2e23db45dd2d1ffd8d479b6f12f0b
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pygfx/wgpu-py/compare/v0.32.0...v0.33.0

Changelog: https://github.com/pygfx/wgpu-py/blob/v0.33.0/CHANGELOG.md
---
 pkgs/development/python-modules/wgpu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wgpu/default.nix b/pkgs/development/python-modules/wgpu/default.nix
index cf1bb998a6c5..c6274c298133 100644
--- a/pkgs/development/python-modules/wgpu/default.nix
+++ b/pkgs/development/python-modules/wgpu/default.nix
@@ -39,14 +39,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "wgpu";
-  version = "0.32.0";
+  version = "0.33.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pygfx";
     repo = "wgpu-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YkzZ0ZTq+zJfCctRn9WtoBI6l36uPnMlc/wc+OSJ8jQ=";
+    hash = "sha256-IP4PBv1r+oIydZUuW+Nkhka8eq+NVhk7xyECZM5FpZE=";
   };
 
   postPatch =
