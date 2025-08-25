From: "Henri Rosten" <henri.rosten@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulnix: 1.11.0 -> 1.12.0
Date: Mon, 25 Aug 2025 19:45:05 +0000
Message-ID: <436863.patch.baf0c3c7ef9b@nixpkgs.nixlore.dev>
In-Reply-To: <436863@nixpkgs.nixlore.dev>
References: <436863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436863/commits/baf0c3c7ef9b04fafe9274bc4dd5ceb57a29eb1c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Henri Rosten <henri.rosten@unikie.com>
(cherry picked from commit 9de2b9fddb16f73411bba341324eaa33d738d17e)
---
 pkgs/by-name/vu/vulnix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vulnix/package.nix b/pkgs/by-name/vu/vulnix/package.nix
index c9075f43ea7c..58d6fec05783 100644
--- a/pkgs/by-name/vu/vulnix/package.nix
+++ b/pkgs/by-name/vu/vulnix/package.nix
@@ -8,13 +8,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "vulnix";
-  version = "1.11.0";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "vulnix";
     tag = version;
-    hash = "sha256-bQjmAmTRP/ce25hSP1nTtuDmUtk46DxkKWtylJRoj3s=";
+    hash = "sha256-Z13YbGpXnOZByweGhsdmNwpYelcd96/jlWyvnsmn7tM=";
   };
 
   __darwinAllowLocalNetworking = true;
