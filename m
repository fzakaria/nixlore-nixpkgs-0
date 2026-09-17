From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.midea-local: 11.0.1 -> 12.0.0
Date: Thu, 17 Sep 2026 20:54:11 +0000
Message-ID: <564336.patch.a19478232103@nixpkgs.nixlore.dev>
In-Reply-To: <564336@nixpkgs.nixlore.dev>
References: <564336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564336/commits/a19478232103d2eeaa75727b048137cc6f2b099c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/midea-local/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/midea-local/default.nix b/pkgs/development/python-modules/midea-local/default.nix
index ecf4aa2adbce..110723355c74 100644
--- a/pkgs/development/python-modules/midea-local/default.nix
+++ b/pkgs/development/python-modules/midea-local/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "midea-local";
-  version = "11.0.1";
+  version = "12.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "midea-lan";
     repo = "midea-local";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9Yx3i/zZvVqZrlsbLxkWWFAITFnwOAaaiBoFfjaYbKw=";
+    hash = "sha256-soMyicK+V7AGw1jlpgRTT806uepfmFVKXJkNXcXfv0U=";
   };
 
   build-system = [ setuptools ];
