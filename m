From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fireworks-ai: 1.2.26 -> 1.2.33
Date: Mon, 09 Nov 2026 15:27:53 +0000
Message-ID: <585526.patch.1b32b4a892ba@nixpkgs.nixlore.dev>
In-Reply-To: <585526@nixpkgs.nixlore.dev>
References: <585526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585526/commits/1b32b4a892ba0578da7d7c9dc6c53b3544cb921e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fireworks-ai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fireworks-ai/default.nix b/pkgs/development/python-modules/fireworks-ai/default.nix
index 749e8c1cdd20..b8ba2bc41751 100644
--- a/pkgs/development/python-modules/fireworks-ai/default.nix
+++ b/pkgs/development/python-modules/fireworks-ai/default.nix
@@ -37,14 +37,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fireworks-ai";
-  version = "1.2.26";
+  version = "1.2.33";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fw-ai-external";
     repo = "python-sdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hEJqgigcIvIKaWQ8R5npX6CQ2Rk3JkzavOdhbqtnpew=";
+    hash = "sha256-UwJTdXZdo4YV4sAYR1pIgqDGAaD1wfIAVY2JWlvx26E=";
   };
 
   postPatch = ''
