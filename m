From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.iamdata: 0.1.202512011 -> 0.1.202512021
Date: Tue, 02 Dec 2025 15:31:38 +0000
Message-ID: <467167.patch.05b41f820904@nixpkgs.nixlore.dev>
In-Reply-To: <467167@nixpkgs.nixlore.dev>
References: <467167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467167/commits/05b41f8209046a779789de66daff40b6115044fd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202512011...v0.1.202512021

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202512021
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 412053fe01e5..e1983df69e40 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "iamdata";
-  version = "0.1.202512011";
+  version = "0.1.202512021";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${version}";
-    hash = "sha256-tS7EwgY9243rhsxxXzghMwT+gp1z76inDleWqpw8lZg=";
+    hash = "sha256-ppNMCd80J1Vi/FTPzsASk4Kjyedi1i9es4HerqWOL04=";
   };
 
   __darwinAllowLocalNetworking = true;
