From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioshelly: 13.33.0 -> 13.34.1
Date: Fri, 09 Oct 2026 00:34:21 +0000
Message-ID: <571931.patch.bfc0a2da2e6d@nixpkgs.nixlore.dev>
In-Reply-To: <571931@nixpkgs.nixlore.dev>
References: <571931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571931/commits/bfc0a2da2e6db240dfe2a87fb6d6d803665b49d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioshelly/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioshelly/default.nix b/pkgs/development/python-modules/aioshelly/default.nix
index 588cc0a351ad..9bbf5e6064e6 100644
--- a/pkgs/development/python-modules/aioshelly/default.nix
+++ b/pkgs/development/python-modules/aioshelly/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioshelly";
-  version = "13.33.0";
+  version = "13.34.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aioshelly";
     tag = finalAttrs.version;
-    hash = "sha256-9GwPTfcMPxxK7s0NWJAKWDhpUolfg5ZybwrJH8kU5C8=";
+    hash = "sha256-YG/DQma5bTJGKpx3eHvc0Nfb8iHs/gqRuhzv/LnffHs=";
   };
 
   build-system = [ setuptools ];
