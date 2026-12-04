From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastcore: 2.3.13 -> 2.3.18
Date: Fri, 04 Dec 2026 11:12:22 +0000
Message-ID: <597468.patch.d58cdf4cb405@nixpkgs.nixlore.dev>
In-Reply-To: <597468@nixpkgs.nixlore.dev>
References: <597468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597468/commits/d58cdf4cb405f14af8419b94a822b5edd8795ef2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AnswerDotAI/fastcore/compare/2.3.13...2.3.18

Changelog: https://github.com/AnswerDotAI/fastcore/blob/2.3.18/CHANGELOG.md
---
 pkgs/development/python-modules/fastcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index 3ee4ff8c60c8..4ad085d26063 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastcore";
-  version = "2.3.13";
+  version = "2.3.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastcore";
     tag = finalAttrs.version;
-    hash = "sha256-lVVqeQU2WetNudNRx8RRvX8D6e7P8w6OsuNRoCuQs88=";
+    hash = "sha256-j4kmBLqWqqz7S6o1C8WSw5uMRWouE9MZQkqmssVTLT0=";
   };
 
   build-system = [ setuptools ];
