From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typesense: 1.3.0 -> 1.1.1
Date: Tue, 19 May 2026 08:56:42 +0000
Message-ID: <521875.patch.2088715c7a42@nixpkgs.nixlore.dev>
In-Reply-To: <521875@nixpkgs.nixlore.dev>
References: <521875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521875/commits/2088715c7a420dccdd189131ce8b95339ae95117
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a6978115aeb8f67db29b7f050df6cdf733558047.
---
 pkgs/development/python-modules/typesense/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/typesense/default.nix b/pkgs/development/python-modules/typesense/default.nix
index f3fb86c02caf..78441621aa8d 100644
--- a/pkgs/development/python-modules/typesense/default.nix
+++ b/pkgs/development/python-modules/typesense/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "typesense";
-  version = "1.3.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "typesense";
     repo = "typesense-python";
     tag = "v${version}";
-    hash = "sha256-b3t4l02tOiSMrkqZACV6l5f+Kb5Wfcnq9ZZCld1SKBU=";
+    hash = "sha256-vo9DW4kinb00zWW4yX8ibyelQxW3eVabn+oMddPEd18=";
   };
 
   patches = [
