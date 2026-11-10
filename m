From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyter-ydoc: 4.2.0 -> 4.2.1
Date: Tue, 10 Nov 2026 17:34:04 +0000
Message-ID: <586273.patch.aa836e312814@nixpkgs.nixlore.dev>
In-Reply-To: <586273@nixpkgs.nixlore.dev>
References: <586273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586273/commits/aa836e312814f888eaf118a5080cdb371e94d51d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyter-ydoc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-ydoc/default.nix b/pkgs/development/python-modules/jupyter-ydoc/default.nix
index 0a2d80e60bb2..408ab6060111 100644
--- a/pkgs/development/python-modules/jupyter-ydoc/default.nix
+++ b/pkgs/development/python-modules/jupyter-ydoc/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jupyter-ydoc";
-  version = "4.2.0";
+  version = "4.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jupyter-server";
     repo = "jupyter_ydoc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DQrNJjjxeljhn8QvCTqQ0VQkbMBqb9W+znkWg0imRc8=";
+    hash = "sha256-u7v+3TMRw1RiDSYBa16fNvrfa5FAU0LMQqsSL24PZRM=";
   };
 
   build-system = [
