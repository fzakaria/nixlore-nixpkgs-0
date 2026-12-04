From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tensorboard: 2.21.0 -> 2.22.0
Date: Fri, 04 Dec 2026 07:17:49 +0000
Message-ID: <597376.patch.199f12256ae9@nixpkgs.nixlore.dev>
In-Reply-To: <597376@nixpkgs.nixlore.dev>
References: <597376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597376/commits/199f12256ae9d987108d3a19a291a850817272f3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tensorflow/tensorboard/compare/2.21.0...2.22.0

Changelog: https://github.com/tensorflow/tensorboard/blob/2.22.0/RELEASE.md

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/tensorboard/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tensorboard/default.nix b/pkgs/development/python-modules/tensorboard/default.nix
index c81d8b3a25ff..5c74ce67260c 100644
--- a/pkgs/development/python-modules/tensorboard/default.nix
+++ b/pkgs/development/python-modules/tensorboard/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tensorboard";
-  version = "2.21.0";
+  version = "2.22.0";
   format = "wheel";
 
   # tensorflow/tensorboard is built from a downloaded wheel, because
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     format = "wheel";
     dist = "py3";
     python = "py3";
-    hash = "sha256-cnkxbctr1bw5HWI96oQVMSmc3hiHMQ6BM7w0qZbTIlU=";
+    hash = "sha256-rj/XdGYleJqWN2ubZBGNJ0b1/v5gjQm4fx8N+aCIbzQ=";
   };
 
   dependencies = [
