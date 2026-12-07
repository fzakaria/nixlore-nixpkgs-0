From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.finetuning-scheduler: 2.14.1 -> 2.15.0
Date: Mon, 07 Dec 2026 23:53:17 +0000
Message-ID: <599016.patch.d9cf3e2a51b6@nixpkgs.nixlore.dev>
In-Reply-To: <599016@nixpkgs.nixlore.dev>
References: <599016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599016/commits/d9cf3e2a51b6c9b26eb1bfeac8f692af87450299
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/speediedan/finetuning-scheduler/compare/v2.14.1...v2.15.0

Changelog: https://github.com/speediedan/finetuning-scheduler/blob/v2.15.0/CHANGELOG.md
---
 .../python-modules/finetuning-scheduler/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/finetuning-scheduler/default.nix b/pkgs/development/python-modules/finetuning-scheduler/default.nix
index 418a32beb1a1..c1bb331ef6d9 100644
--- a/pkgs/development/python-modules/finetuning-scheduler/default.nix
+++ b/pkgs/development/python-modules/finetuning-scheduler/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "finetuning-scheduler";
-  version = "2.14.1";
+  version = "2.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "speediedan";
     repo = "finetuning-scheduler";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OUDYqruMHBmr8ZMIg9A/VnOjf6REyxVsMYX4EdO7WHo=";
+    hash = "sha256-6WIX9tj+AJ2ksznpo7hLHqwei0i/YnSsgu2P/koLwwg=";
   };
 
   build-system = [ setuptools ];
