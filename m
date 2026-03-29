From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202603271 -> 0.1.202603291
Date: Sun, 29 Mar 2026 05:35:34 +0000
Message-ID: <504610.patch.e97f3b9ef36e@nixpkgs.nixlore.dev>
In-Reply-To: <504610@nixpkgs.nixlore.dev>
References: <504610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504610/commits/e97f3b9ef36e74f149e6f286904ba3a288f85a67
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 881b26f4c993..1cdb7323ee7a 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202603271";
+  version = "0.1.202603291";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-v25fp1KvR51wATdOP1eBgtNhxcQ7olAHR85KzSdSU/g=";
+    hash = "sha256-3HQp6yRtFz5Y3SJzEBRfjhzbqRAD5wRxixO/DK0TdKc=";
   };
 
   __darwinAllowLocalNetworking = true;
