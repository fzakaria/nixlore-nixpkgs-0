From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioacaia: 0.2.2 -> 0.2.3
Date: Sat, 10 Oct 2026 08:02:59 +0000
Message-ID: <572382.patch.000892f632c0@nixpkgs.nixlore.dev>
In-Reply-To: <572382@nixpkgs.nixlore.dev>
References: <572382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572382/commits/000892f632c09751d311295f39d58b8ba270f1ab
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zweckj/aioacaia/compare/v0.2.2...v0.2.3

Changelog: https://github.com/zweckj/aioacaia/releases/tag/v0.2.3
---
 pkgs/development/python-modules/aioacaia/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioacaia/default.nix b/pkgs/development/python-modules/aioacaia/default.nix
index 9907afcefef0..572a5cc8c608 100644
--- a/pkgs/development/python-modules/aioacaia/default.nix
+++ b/pkgs/development/python-modules/aioacaia/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "aioacaia";
-  version = "0.2.2";
+  version = "0.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zweckj";
     repo = "aioacaia";
     tag = "v${version}";
-    hash = "sha256-bwfJTSVVw9TVmpUdhHrLDD+yU6D90xfIL1+6GWxDdE8=";
+    hash = "sha256-asD/ZmlKVn0wwElpNS8EsfHDR80waf8+2FaIxf2WWbI=";
   };
 
   build-system = [ setuptools ];
