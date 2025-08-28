From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aioamazondevices: 5.0.0 -> 5.0.1
Date: Thu, 28 Aug 2025 10:20:10 +0000
Message-ID: <437868.patch.58a95e1c7892@nixpkgs.nixlore.dev>
In-Reply-To: <437868@nixpkgs.nixlore.dev>
References: <437868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437868/commits/58a95e1c78920123cc01a3384ece6f6d6ee7f98e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chemelli74/aioamazondevices/compare/v5.0.0...v5.0.1

Changelog: https://github.com/chemelli74/aioamazondevices/blob/v5.0.1/CHANGELOG.md
---
 pkgs/development/python-modules/aioamazondevices/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioamazondevices/default.nix b/pkgs/development/python-modules/aioamazondevices/default.nix
index 435c52643f15..f2073236da81 100644
--- a/pkgs/development/python-modules/aioamazondevices/default.nix
+++ b/pkgs/development/python-modules/aioamazondevices/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "aioamazondevices";
-  version = "5.0.0";
+  version = "5.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chemelli74";
     repo = "aioamazondevices";
     tag = "v${version}";
-    hash = "sha256-MB7CRYHT4V7JvNFkdX9x/fMRkJrHwF4XnQ2eH0kD8Ng=";
+    hash = "sha256-COuLgNFWyxrprFdsvpKtqj7wTaKIqI26T9sbaIuQXg0=";
   };
 
   build-system = [ poetry-core ];
