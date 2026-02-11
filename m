From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.iamdata: 0.1.202602081 -> 0.1.202602091
Date: Wed, 11 Feb 2026 15:39:25 +0000
Message-ID: <489442.patch.b9103d03f866@nixpkgs.nixlore.dev>
In-Reply-To: <489442@nixpkgs.nixlore.dev>
References: <489442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489442/commits/b9103d03f866561e62d414a9b54ee7e4945b3b0d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202602081...v0.1.202602091

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202602091
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 8d4b53158983..a50f2a015405 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202602081";
+  version = "0.1.202602091";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qv5TRKaveJJR4pjSWeEifCJn/nP5PTk+K5YhQPJNihw=";
+    hash = "sha256-5WosZuh7PKoAsaSRADiuIRR8xmk8jBcSK078IjUcleE=";
   };
 
   __darwinAllowLocalNetworking = true;
