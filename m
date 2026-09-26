From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.graphemeu: 0.10.0 -> 0.11.0
Date: Sat, 26 Sep 2026 04:11:38 +0000
Message-ID: <567050.patch.1464b11d5c1c@nixpkgs.nixlore.dev>
In-Reply-To: <567050@nixpkgs.nixlore.dev>
References: <567050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567050/commits/1464b11d5c1c6d5479feaf6ae252256d2ff2c151
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graphemeu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/graphemeu/default.nix b/pkgs/development/python-modules/graphemeu/default.nix
index bb55c7cd2179..a858f04ba923 100644
--- a/pkgs/development/python-modules/graphemeu/default.nix
+++ b/pkgs/development/python-modules/graphemeu/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "graphemeu";
-  version = "0.10.0";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "timendum";
     repo = "grapheme";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qDspbeOmlfQ4VLPdKEuxNPYilKjwUcAJiEOMfx9fFlI=";
+    hash = "sha256-NheVptk7qP7beUd9iFQExaoj4rO7l4ZgI4aS5H7ZS5M=";
   };
 
   build-system = [
