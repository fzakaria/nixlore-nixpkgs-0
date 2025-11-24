From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.unstructured-client: 0.42.3 -> 0.42.4
Date: Mon, 24 Nov 2025 20:05:09 +0000
Message-ID: <464683.patch.fa87b8fbac05@nixpkgs.nixlore.dev>
In-Reply-To: <464683@nixpkgs.nixlore.dev>
References: <464683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464683/commits/fa87b8fbac05438f1b922e6423f216eb5e29c62e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Unstructured-IO/unstructured-python-client/compare/v0.42.3...v0.42.4

Changelog: https://github.com/Unstructured-IO/unstructured-python-client/blob/v0.42.4/RELEASES.md
---
 .../python-modules/unstructured-client/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unstructured-client/default.nix b/pkgs/development/python-modules/unstructured-client/default.nix
index 0bf324291f84..90aeb49d74db 100644
--- a/pkgs/development/python-modules/unstructured-client/default.nix
+++ b/pkgs/development/python-modules/unstructured-client/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "unstructured-client";
-  version = "0.42.3";
+  version = "0.42.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Unstructured-IO";
     repo = "unstructured-python-client";
     tag = "v${version}";
-    hash = "sha256-n13+ET4w+g9Ldygi+3bgn8X5r5ofMowA4ZJZsqnqIkk=";
+    hash = "sha256-gSUjv6LghlrSkwFxUqrnFeSSL5V7ryxI0IPRWkEGZ84=";
   };
 
   preBuild = ''
