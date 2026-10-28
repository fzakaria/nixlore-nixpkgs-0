From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202610271 -> 0.1.202610281
Date: Wed, 28 Oct 2026 07:10:53 +0000
Message-ID: <579951.patch.b03d4b7eb422@nixpkgs.nixlore.dev>
In-Reply-To: <579951@nixpkgs.nixlore.dev>
References: <579951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579951/commits/b03d4b7eb4227ed4b08135e21be6712e3c7af1de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202610271...v0.1.202610281

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202610281
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 02954a724ff1..7fb5a6e32954 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202610271";
+  version = "0.1.202610281";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MdlDpv4OwICqpB/ki7slqpavNW52UMjVEwz+e7gpWN0=";
+    hash = "sha256-WKx+18rdvofWKEIRXJNZsWbzD/tB+Hd02mFcSDC8Jjc=";
   };
 
   __darwinAllowLocalNetworking = true;
