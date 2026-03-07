From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] python3Packages.typedmonarchmoney: 0.5.0 -> 0.7.0
Date: Sat, 07 Mar 2026 09:00:37 +0000
Message-ID: <497493.patch.4c54aa6c372a@nixpkgs.nixlore.dev>
In-Reply-To: <497493@nixpkgs.nixlore.dev>
References: <497493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497493/commits/4c54aa6c372a0f4a9ec23ccfcf5c67db82a6bb73
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jeeftor/monarchmoney-typed/compare/v0.5.0...v0.7.0

Changelog: https://github.com/jeeftor/monarchmoney-typed/releases/tag/v0.7.0
---
 pkgs/development/python-modules/typedmonarchmoney/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/typedmonarchmoney/default.nix b/pkgs/development/python-modules/typedmonarchmoney/default.nix
index 6035806e06f9..902e3c7b957c 100644
--- a/pkgs/development/python-modules/typedmonarchmoney/default.nix
+++ b/pkgs/development/python-modules/typedmonarchmoney/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "typedmonarchmoney";
-  version = "0.5.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jeeftor";
     repo = "monarchmoney-typed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pe/j6UnW9N3x/TYp4VyyVTwk2hTGHLTlnEYL6MNziuw=";
+    hash = "sha256-Tx5JxHAJeNWLzCSAXOvb2+QsS8PU5hK28141BnooZps=";
   };
 
   build-system = [ hatchling ];
