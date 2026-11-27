From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyavm: 0.9.9 -> 0.9.10
Date: Fri, 27 Nov 2026 07:59:45 +0000
Message-ID: <594008.patch.ee739f4e684f@nixpkgs.nixlore.dev>
In-Reply-To: <594008@nixpkgs.nixlore.dev>
References: <594008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594008/commits/ee739f4e684f7ee34341f2328f20fc1b49068428
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyavm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyavm/default.nix b/pkgs/development/python-modules/pyavm/default.nix
index a921806106d2..521acc3cce4f 100644
--- a/pkgs/development/python-modules/pyavm/default.nix
+++ b/pkgs/development/python-modules/pyavm/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyavm";
-  version = "0.9.9";
+  version = "0.9.10";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-vA9gXZV8H9bXdlUj/LqLmnI3esbFFGHCqDj+RGALzZo=";
+    hash = "sha256-f2B+wtDOcyBNFO7lxUX0INT1t6w/WSenrdeBcvmQbcE=";
   };
 
   build-system = [
