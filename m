From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.smpclient: set `__darwinAllowLocalNetworking` to true
Date: Mon, 08 Jun 2026 23:59:49 +0000
Message-ID: <529706.patch.7d1948826aed@nixpkgs.nixlore.dev>
In-Reply-To: <529706@nixpkgs.nixlore.dev>
References: <529706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529706/commits/7d1948826aed97b3de420754ab85b3fafb0242b6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d3675a90ee34de04a84efb3ab1c6070a1252403e)
---
 pkgs/development/python-modules/smpclient/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/smpclient/default.nix b/pkgs/development/python-modules/smpclient/default.nix
index f711cccca14f..ab15d1a01dcd 100644
--- a/pkgs/development/python-modules/smpclient/default.nix
+++ b/pkgs/development/python-modules/smpclient/default.nix
@@ -26,6 +26,7 @@ buildPythonPackage rec {
   };
 
   env.HATCH_BUILD_HOOK_VCS_VERSION = version;
+  __darwinAllowLocalNetworking = true;
 
   build-system = [
     hatchling
