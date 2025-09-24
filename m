From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "python3Packages.google-cloud-iam: 2.19.0 -> 3.31.3"
Date: Wed, 24 Sep 2025 18:30:09 +0000
Message-ID: <445858.patch.a24e34f418df@nixpkgs.nixlore.dev>
In-Reply-To: <445858@nixpkgs.nixlore.dev>
References: <445858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445858/commits/a24e34f418df96e4f0110b6e0dd05f0cec38cef1
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 984c12a99089d7a55261e87400e48d1a8b0016a2 due to a
bad update.
---
 .../development/python-modules/google-cloud-iam/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-iam/default.nix b/pkgs/development/python-modules/google-cloud-iam/default.nix
index 21e96f3e9aa9..a9f77a1c8582 100644
--- a/pkgs/development/python-modules/google-cloud-iam/default.nix
+++ b/pkgs/development/python-modules/google-cloud-iam/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-iam";
-  version = "3.31.3";
+  version = "2.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
-    tag = "google-cloud-build-v${version}";
-    hash = "sha256-qQ+8X6I8lt4OTgbvODsbdab2dYUk0wxWsbaVT2T651U=";
+    tag = "google-cloud-iam-v${version}";
+    hash = "sha256-E1LISOLQcXqUMTTPLR+lwkR6gF1fuGGB44j38cIK/Z4=";
   };
 
   sourceRoot = "${src.name}/packages/google-cloud-iam";
