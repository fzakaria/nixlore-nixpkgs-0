From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reflex: 0.8.26 -> 0.8.27
Date: Sat, 07 Mar 2026 13:31:56 +0000
Message-ID: <497558.patch.bd7572c2cb95@nixpkgs.nixlore.dev>
In-Reply-To: <497558@nixpkgs.nixlore.dev>
References: <497558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497558/commits/bd7572c2cb95e2ad4fe86675d3fec737e77ab5d2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/reflex-dev/reflex/compare/v0.8.26...v0.8.27

Changelog: https://github.com/reflex-dev/reflex/releases/tag/v0.8.27
---
 pkgs/development/python-modules/reflex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
index 9ee405aa9985..33d9b6ef5f30 100644
--- a/pkgs/development/python-modules/reflex/default.nix
+++ b/pkgs/development/python-modules/reflex/default.nix
@@ -49,14 +49,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "reflex";
-  version = "0.8.26";
+  version = "0.8.27";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "reflex-dev";
     repo = "reflex";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pV7J+O7WaD7hzrjvqOFtrj8CKT+SX6KWHot/VxEMtZQ=";
+    hash = "sha256-i6aMzFVvy/PKVk0eK250S3kDbaRKhgykBnRrPA8H42E=";
   };
 
   # For some reason, pre_commit is supposedly missing when python>=3.14
