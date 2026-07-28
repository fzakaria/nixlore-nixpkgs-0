From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202607271 -> 0.1.202607281
Date: Tue, 28 Jul 2026 17:24:12 +0000
Message-ID: <546762.patch.900d9da7a449@nixpkgs.nixlore.dev>
In-Reply-To: <546762@nixpkgs.nixlore.dev>
References: <546762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546762/commits/900d9da7a44960d2ce02ca62a3dd6e9d9d6b4ea6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 7e0b7b15a74b..a439b5a7c875 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202607271";
+  version = "0.1.202607281";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ro9CwvLa6+4bXODd7F4Ca7T9pFr9lUY930aKNVsDKic=";
+    hash = "sha256-YJTY/+74j9RWCNqBbo5ktOw9Xp4IEfMs+6R9tohJA3s=";
   };
 
   __darwinAllowLocalNetworking = true;
