From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.alexapy: 1.29.16 -> 1.29.17
Date: Sun, 22 Feb 2026 15:26:15 +0000
Message-ID: <493061.patch.d220689667af@nixpkgs.nixlore.dev>
In-Reply-To: <493061@nixpkgs.nixlore.dev>
References: <493061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493061/commits/d220689667af07f2a364f81d9c08b94f6d8f5614
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/keatontaylor/alexapy/-/compare/v1.29.16...v1.29.17

Changelog: https://gitlab.com/keatontaylor/alexapy/-/blob/v1.29.17/CHANGELOG.md
---
 pkgs/development/python-modules/alexapy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alexapy/default.nix b/pkgs/development/python-modules/alexapy/default.nix
index 06a2e3485a61..4d83bf085028 100644
--- a/pkgs/development/python-modules/alexapy/default.nix
+++ b/pkgs/development/python-modules/alexapy/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alexapy";
-  version = "1.29.16";
+  version = "1.29.17";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "keatontaylor";
     repo = "alexapy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SjY9xl/ogs7sxYo/NrcAezLDO703XAdK4d6Vv+qvYn0=";
+    hash = "sha256-5iH7nk8TwlwM56rXxaHKcpvOJ1pLge7PZ1C1f9NALlM=";
   };
 
   pythonRelaxDeps = [ "aiofiles" ];
