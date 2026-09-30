From: "Dennis Bogers" <dennis@bogers.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.rq: 2.10 -> 2.12
Date: Wed, 30 Sep 2026 16:10:02 +0000
Message-ID: <568721.patch.3bb076329046@nixpkgs.nixlore.dev>
In-Reply-To: <568721@nixpkgs.nixlore.dev>
References: <568721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568721/commits/3bb0763290465cea5d57d737eb8718dd815425a4
X-GitHub-Login: DenzoNL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rq/rq/releases/tag/v2.12

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/rq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
index 40457b6271dc..009862f74a88 100644
--- a/pkgs/development/python-modules/rq/default.nix
+++ b/pkgs/development/python-modules/rq/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rq";
-  version = "2.10";
+  version = "2.12";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "rq";
     repo = "rq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-D5K9N5egGdysskfyjriANgytHWK0E+JMvyEpJt9QJyo=";
+    hash = "sha256-EGgOeATfuRONPxfbgBqrgK8tk4Ehg9El7bTGOVX4cLY=";
   };
 
   build-system = [ hatchling ];
