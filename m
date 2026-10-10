From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.renault-api: 0.5.14 -> 0.5.15
Date: Sat, 10 Oct 2026 11:16:34 +0000
Message-ID: <572455.patch.973eb31b449e@nixpkgs.nixlore.dev>
In-Reply-To: <572455@nixpkgs.nixlore.dev>
References: <572455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572455/commits/973eb31b449ec921faac80c23bf5d3431356a3b4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hacf-fr/renault-api/compare/v0.5.14...v0.5.15

Changelog: https://github.com/hacf-fr/renault-api/releases/tag/v0.5.15
---
 pkgs/development/python-modules/renault-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/renault-api/default.nix b/pkgs/development/python-modules/renault-api/default.nix
index fb9c373047b1..c88e4f9dc297 100644
--- a/pkgs/development/python-modules/renault-api/default.nix
+++ b/pkgs/development/python-modules/renault-api/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "renault-api";
-  version = "0.5.14";
+  version = "0.5.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hacf-fr";
     repo = "renault-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bnql9nnRlVZa2d5FdejfLJp2rNi0wNXUdNOmMuLnQ+0=";
+    hash = "sha256-hlnWSNTckmSOEC58dhGjra1wSkKrffJnIAJNZfyCsIs=";
   };
 
   postPatch = ''
