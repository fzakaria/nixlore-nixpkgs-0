From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nats-py: 2.15.0 -> 2.16.0
Date: Sat, 24 Oct 2026 19:13:05 +0000
Message-ID: <578444.patch.dab99810ef54@nixpkgs.nixlore.dev>
In-Reply-To: <578444@nixpkgs.nixlore.dev>
References: <578444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578444/commits/dab99810ef54b5c3ee4d428e7299b51109c0cfda
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nats-io/nats.py/compare/v2.15.0...v2.16.0

Changelog: https://github.com/nats-io/nats.py/releases/tag/v2.16.0
---
 pkgs/development/python-modules/nats-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nats-py/default.nix b/pkgs/development/python-modules/nats-py/default.nix
index ac89b87e5fa9..0fb69e4d3d98 100644
--- a/pkgs/development/python-modules/nats-py/default.nix
+++ b/pkgs/development/python-modules/nats-py/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nats-py";
-  version = "2.15.0";
+  version = "2.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nats-io";
     repo = "nats.py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rs+C++g21dKZ6c7L5dJYqWSiv4J8qMGobW7R8icUfVw=";
+    hash = "sha256-4EDK/MXXOiuwLBgZx+3aFLYRoBpLNKTto2ij1+OZb2A=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/nats";
