From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-storage-control: 1.12.0 -> 1.13.0
Date: Wed, 12 Aug 2026 00:00:50 +0000
Message-ID: <551684.patch.3899048f8e17@nixpkgs.nixlore.dev>
In-Reply-To: <551684@nixpkgs.nixlore.dev>
References: <551684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551684/commits/3899048f8e177410dacdccbb25be50badd161678
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/googleapis/google-cloud-python/compare/google-cloud-storage-control-v1.12.0...google-cloud-storage-control-v1.13.0

Changelog: https://github.com/googleapis/google-cloud-python/blob/google-cloud-storage-control-v1.13.0/packages/google-cloud-storage-control/CHANGELOG.md
---
 .../python-modules/google-cloud-storage-control/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-storage-control/default.nix b/pkgs/development/python-modules/google-cloud-storage-control/default.nix
index fe7e1d749c2b..49f8a4f565c5 100644
--- a/pkgs/development/python-modules/google-cloud-storage-control/default.nix
+++ b/pkgs/development/python-modules/google-cloud-storage-control/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-storage-control";
-  version = "1.12.0";
+  version = "1.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
     tag = "google-cloud-storage-control-v${finalAttrs.version}";
-    hash = "sha256-M/7uDWWz4YCfxa4gyM9BaAo10iyTMvtR2MhNpdFYnis=";
+    hash = "sha256-JFjdPfUFOyOwp5HwYCpZ7201FbrzBittWJk1+iPs6bs=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/google-cloud-storage-control";
