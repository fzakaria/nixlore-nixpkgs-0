From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jq: 1.12.0 -> 1.13.0
Date: Thu, 29 Oct 2026 11:39:18 +0000
Message-ID: <580479.patch.3a1c30f0221e@nixpkgs.nixlore.dev>
In-Reply-To: <580479@nixpkgs.nixlore.dev>
References: <580479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580479/commits/3a1c30f0221ee66e72a75e7663be0c6982327cdf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jq/default.nix b/pkgs/development/python-modules/jq/default.nix
index 92b1a6cca48f..f649411da48d 100644
--- a/pkgs/development/python-modules/jq/default.nix
+++ b/pkgs/development/python-modules/jq/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "jq";
-  version = "1.12.0";
+  version = "1.13.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "mwilliamson";
     repo = "jq.py";
     tag = version;
-    hash = "sha256-glWEqoS+QaoIiBJu9DXd+VvhPnWOgRT4VaYfMpjbR5g=";
+    hash = "sha256-ECj/vU7A6acBdyJiYHGsABKAX3grJJXAIQqmCALN27Y=";
   };
 
   env.JQPY_USE_SYSTEM_LIBS = 1;
