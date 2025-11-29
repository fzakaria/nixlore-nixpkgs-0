From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octodns: 1.13.0 -> 1.15.0
Date: Sat, 29 Nov 2025 01:57:14 +0000
Message-ID: <466134.patch.e6c6f4b833e4@nixpkgs.nixlore.dev>
In-Reply-To: <466134@nixpkgs.nixlore.dev>
References: <466134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466134/commits/e6c6f4b833e40964d53e1b4e2be846259c168d45
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5b1356ca828109f403564a2ae18c21368a3e6daa)
---
 pkgs/by-name/oc/octodns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/package.nix b/pkgs/by-name/oc/octodns/package.nix
index 35b2285ef9ef..f52003327919 100644
--- a/pkgs/by-name/oc/octodns/package.nix
+++ b/pkgs/by-name/oc/octodns/package.nix
@@ -19,7 +19,7 @@ let
 in
 python3Packages.buildPythonApplication rec {
   pname = "octodns";
-  version = "1.13.0";
+  version = "1.15.0";
   pyproject = true;
 
   disabled = python.pythonOlder "3.9";
@@ -28,7 +28,7 @@ python3Packages.buildPythonApplication rec {
     owner = "octodns";
     repo = "octodns";
     tag = "v${version}";
-    hash = "sha256-a7vi7if3IbZqyFs/ZwhlN+Byv+SBQaUWk2B7rOPnPCs=";
+    hash = "sha256-wVUMj47Ex2GrCytV0JhmXUKuIwAw59X7+ce/0LhwmkE=";
   };
 
   build-system = with python3Packages; [
