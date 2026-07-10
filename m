From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.gradio: add matplotlib
Date: Fri, 10 Jul 2026 12:55:46 +0000
Message-ID: <540334.patch.427090d4d310@nixpkgs.nixlore.dev>
In-Reply-To: <540334@nixpkgs.nixlore.dev>
References: <540334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540334/commits/427090d4d31013b1952975438b2dc31e381b4c22
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7fe21cc4544dc755d00437c110e0a9b43161e5ef)
---
 pkgs/development/python-modules/gradio/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index b237ca09604c..1bbdae5bdc98 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -33,6 +33,7 @@
   huggingface-hub,
   jinja2,
   markupsafe,
+  matplotlib,
   numpy,
   orjson,
   packaging,
@@ -124,6 +125,7 @@ buildPythonPackage (finalAttrs: {
     "aiofiles"
     "tomlkit"
   ];
+
   dependencies = [
     aiofiles
     anyio
@@ -136,6 +138,7 @@ buildPythonPackage (finalAttrs: {
     huggingface-hub
     jinja2
     markupsafe
+    matplotlib
     numpy
     orjson
     packaging
