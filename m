From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.holistic-trace-analysis: organize inputs
Date: Thu, 16 Oct 2025 20:28:50 +0000
Message-ID: <452716.patch.d2cb5dcb6486@nixpkgs.nixlore.dev>
In-Reply-To: <452716@nixpkgs.nixlore.dev>
References: <452716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452716/commits/d2cb5dcb64862c4d8e01871e03ff78f58b3fe8e8
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/holistic-trace-analysis/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/holistic-trace-analysis/default.nix b/pkgs/development/python-modules/holistic-trace-analysis/default.nix
index 158f787a57bb..fa72f161ad6c 100644
--- a/pkgs/development/python-modules/holistic-trace-analysis/default.nix
+++ b/pkgs/development/python-modules/holistic-trace-analysis/default.nix
@@ -3,14 +3,20 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build system
+  setuptools,
+
+  # dependencies
   jupyterlab,
   numpy,
   pandas,
   plotly,
   pydot,
-  pytestCheckHook,
-  setuptools,
   torch,
+
+  # tests
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
