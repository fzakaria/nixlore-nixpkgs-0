From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyswitchbot: 0.72.1 -> 0.73.0
Date: Sun, 16 Nov 2025 19:53:09 +0000
Message-ID: <462344.patch.b66358a004c8@nixpkgs.nixlore.dev>
In-Reply-To: <462344@nixpkgs.nixlore.dev>
References: <462344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462344/commits/b66358a004c82d6cc167f45baf4265acd6001828
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Danielhiversen/pySwitchbot/compare/0.72.1...0.73.0

Changelog: https://github.com/Danielhiversen/pySwitchbot/releases/tag/0.73.0
---
 pkgs/development/python-modules/pyswitchbot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyswitchbot/default.nix b/pkgs/development/python-modules/pyswitchbot/default.nix
index fbbd3e713495..f2ba308ad487 100644
--- a/pkgs/development/python-modules/pyswitchbot/default.nix
+++ b/pkgs/development/python-modules/pyswitchbot/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "pyswitchbot";
-  version = "0.72.1";
+  version = "0.73.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Danielhiversen";
     repo = "pySwitchbot";
     tag = version;
-    hash = "sha256-QwCeq9EnE7oKqTtb6lmMcEw37dOK7WYbDEC984NujzY=";
+    hash = "sha256-sD2U2xDAoGht/b2THcO5hLgrlAGFqZLgGqbPiUt38I4=";
   };
 
   build-system = [ setuptools ];
