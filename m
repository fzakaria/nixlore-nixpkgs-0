From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.iamdata: 0.1.202612021 -> 0.1.202612031
Date: Thu, 03 Dec 2026 07:51:24 +0000
Message-ID: <596946.patch.fc552a64a1f4@nixpkgs.nixlore.dev>
In-Reply-To: <596946@nixpkgs.nixlore.dev>
References: <596946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596946/commits/fc552a64a1f43c14f64003c4a8d7706efc6d9bb8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202612021...v0.1.202612031

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202612031
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 05a75d75110f..959bb8fff299 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202612021";
+  version = "0.1.202612031";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WjzGGtUkLfz9jjmfIZs7mcy37re/JGRv+qP6ZphkjTw=";
+    hash = "sha256-bHqXrwj0uMXJT2/TFS/GM/vKaYETuHhyiorlRbXKQGE=";
   };
 
   __darwinAllowLocalNetworking = true;
