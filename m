From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codechecker-unwrapped: 6.29.1 -> 6.29.3
Date: Fri, 06 Nov 2026 10:47:18 +0000
Message-ID: <583968.patch.6299a46053c4@nixpkgs.nixlore.dev>
In-Reply-To: <583968@nixpkgs.nixlore.dev>
References: <583968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583968/commits/6299a46053c4b750677f0715d542d5a7de99fa0d
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Ericsson/codechecker/releases/tag/v6.29.2
https://github.com/Ericsson/codechecker/releases/tag/v6.29.3

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/co/codechecker-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/codechecker-unwrapped/package.nix b/pkgs/by-name/co/codechecker-unwrapped/package.nix
index c3035619cd26..d6beaad5f1cf 100644
--- a/pkgs/by-name/co/codechecker-unwrapped/package.nix
+++ b/pkgs/by-name/co/codechecker-unwrapped/package.nix
@@ -8,7 +8,7 @@
 # https://github.com/Ericsson/codechecker/issues/4773
 python313Packages.buildPythonApplication (finalAttrs: {
   pname = "codechecker-unwrapped";
-  version = "6.29.1";
+  version = "6.29.3";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -16,7 +16,7 @@ python313Packages.buildPythonApplication (finalAttrs: {
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "codechecker";
-    hash = "sha256-0D8eO+UumjZXh/t00IUcBLtUUwXJINbFaUG+svkOScQ=";
+    hash = "sha256-E6Af1yUOvxB6+cPzOHRWVMXv4DIMPbnl+HRNTbBRCwI=";
   };
 
   build-system = with python313Packages; [
