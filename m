From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lifx-async: 7.13.1 -> 8.1.2
Date: Wed, 25 Nov 2026 12:43:06 +0000
Message-ID: <593042.patch.11c009e2a8ab@nixpkgs.nixlore.dev>
In-Reply-To: <593042@nixpkgs.nixlore.dev>
References: <593042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593042/commits/11c009e2a8ab502ac8db17296886f1a2b0e009d8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a01e75c32cc5d9086e909fed7e7ea946efda5c8e)
---
 pkgs/development/python-modules/lifx-async/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lifx-async/default.nix b/pkgs/development/python-modules/lifx-async/default.nix
index 33079ff8b04c..213884a2c128 100644
--- a/pkgs/development/python-modules/lifx-async/default.nix
+++ b/pkgs/development/python-modules/lifx-async/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lifx-async";
-  version = "7.13.1";
+  version = "8.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Djelibeybi";
     repo = "lifx-async";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eK1raoy/LqmrzcejElnaCyv6Wf248oZ8/z+dDiPUYiQ=";
+    hash = "sha256-tkkKMVdTayIT5nUpVOC+H/LT9W1XSaAIT70JxHs7cVg=";
   };
 
   build-system = [ hatchling ];
