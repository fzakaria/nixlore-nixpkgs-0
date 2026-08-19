From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linkding: 1.46.1 -> 1.46.2
Date: Wed, 19 Aug 2026 14:54:52 +0000
Message-ID: <554334.patch.f57e78f4a2fe@nixpkgs.nixlore.dev>
In-Reply-To: <554334@nixpkgs.nixlore.dev>
References: <554334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554334/commits/f57e78f4a2fe4bc30a6c4b8c7d088e887e747a38
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sissbruecker/linkding/releases/tag/v1.46.2
---
 pkgs/by-name/li/linkding/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
index 7af28af634e5..188700c366f4 100644
--- a/pkgs/by-name/li/linkding/package.nix
+++ b/pkgs/by-name/li/linkding/package.nix
@@ -14,7 +14,7 @@
   uwsgi,
 }:
 let
-  version = "1.46.1";
+  version = "1.46.2";
 
   python = python3.override {
     self = python;
@@ -77,7 +77,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     owner = "sissbruecker";
     repo = "linkding";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1tXWbcG4lKquI02nYw+CVKJWyCWbD3m5/ieRgbhtQnE=";
+    hash = "sha256-d/APoPxlrsvBqWGOSYLzLPfCgZd4PRPNh/zxcFnvCRA=";
   };
 
   __structuredAttrs = true;
