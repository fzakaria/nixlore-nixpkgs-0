From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.treescope: 0.1.9 -> 0.1.10
Date: Fri, 08 Aug 2025 08:06:54 +0000
Message-ID: <431952.patch.662c3de678a1@nixpkgs.nixlore.dev>
In-Reply-To: <431952@nixpkgs.nixlore.dev>
References: <431952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431952/commits/662c3de678a196111e8f7e8945867f971dfbb3aa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-deepmind/treescope/compare/v0.1.9...v0.1.10

Changelog: https://github.com/google-deepmind/treescope/releases/tag/v0.1.10
---
 pkgs/development/python-modules/treescope/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/treescope/default.nix b/pkgs/development/python-modules/treescope/default.nix
index aa889cc114aa..1fede7454d5b 100644
--- a/pkgs/development/python-modules/treescope/default.nix
+++ b/pkgs/development/python-modules/treescope/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "treescope";
-  version = "0.1.9";
+  version = "0.1.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google-deepmind";
     repo = "treescope";
     tag = "v${version}";
-    hash = "sha256-rLrsG7psY3xkuvNtdRULiMWKzIiWZpJ7TVJhwTNGXRQ=";
+    hash = "sha256-SfycwuI/B7S/rKkaqxtnJI26q89313pvj/Xsomg6qyA=";
   };
 
   build-system = [ flit-core ];
