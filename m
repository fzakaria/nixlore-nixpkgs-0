From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pyswitchbot: 0.75.0 -> 0.76.0
Date: Fri, 09 Jan 2026 20:00:49 +0000
Message-ID: <478503.patch.effff33a5937@nixpkgs.nixlore.dev>
In-Reply-To: <478503@nixpkgs.nixlore.dev>
References: <478503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478503/commits/effff33a593742c3bef1995074e36f24bb8a041c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Danielhiversen/pySwitchbot/compare/0.75.0...0.76.0

Changelog: https://github.com/Danielhiversen/pySwitchbot/releases/tag/0.76.0
---
 pkgs/development/python-modules/pyswitchbot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyswitchbot/default.nix b/pkgs/development/python-modules/pyswitchbot/default.nix
index 4c3cb9c39068..33e3afed019c 100644
--- a/pkgs/development/python-modules/pyswitchbot/default.nix
+++ b/pkgs/development/python-modules/pyswitchbot/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "pyswitchbot";
-  version = "0.75.0";
+  version = "0.76.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Danielhiversen";
     repo = "pySwitchbot";
     tag = version;
-    hash = "sha256-fC5DVY3nGFJQg2uDfXqWjIgzr+pKLzt8mvX2azWCopM=";
+    hash = "sha256-t5ij86Nq5BQONizKRFPeNyleFo7n4RD9pEglLPhS+Gk=";
   };
 
   build-system = [ setuptools ];
