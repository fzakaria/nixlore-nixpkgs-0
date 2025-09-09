From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.aiohomematic: 2025.9.1 -> 2025.9.3
Date: Tue, 09 Sep 2025 19:00:45 +0000
Message-ID: <441556.patch.b03e044a117f@nixpkgs.nixlore.dev>
In-Reply-To: <441556@nixpkgs.nixlore.dev>
References: <441556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441556/commits/b03e044a117f156a04ee7984f3c9d44f1d936302
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/aiohomematic/compare/2025.9.1...2025.9.3

Changelog: https://github.com/SukramJ/aiohomematic/blob/2025.9.3/changelog.md
---
 pkgs/development/python-modules/aiohomematic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomematic/default.nix b/pkgs/development/python-modules/aiohomematic/default.nix
index e5d43e8d21c6..5127cdfcf039 100644
--- a/pkgs/development/python-modules/aiohomematic/default.nix
+++ b/pkgs/development/python-modules/aiohomematic/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "aiohomematic";
-  version = "2025.9.1";
+  version = "2025.9.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "aiohomematic";
     tag = version;
-    hash = "sha256-0Jv+WfLlps60fKfTC3r4/UzIGyEss4bhd3dhUKsdNaY=";
+    hash = "sha256-q4IzFi2ygePikj3XsDmiNKIFk8pzgY6FktHLPeV5XSc=";
   };
 
   postPatch = ''
