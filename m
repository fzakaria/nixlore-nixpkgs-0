From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.multipart: 1.3.0 -> 1.3.1
Date: Tue, 17 Mar 2026 02:27:04 +0000
Message-ID: <500602.patch.ac9e21ddbe67@nixpkgs.nixlore.dev>
In-Reply-To: <500602@nixpkgs.nixlore.dev>
References: <500602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500602/commits/ac9e21ddbe67dc408ffd613c51b29e21926d515b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/defnull/multipart/compare/v1.3.0...v1.3.1

Changelog: https://github.com/defnull/multipart/releases/tag/v1.3.1
(cherry picked from commit c8834c10905e49cf28b70d245ccb15284bbc12dd)
---
 pkgs/development/python-modules/multipart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/multipart/default.nix b/pkgs/development/python-modules/multipart/default.nix
index 4eb143a42c57..1d02c7d6a0c3 100644
--- a/pkgs/development/python-modules/multipart/default.nix
+++ b/pkgs/development/python-modules/multipart/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "multipart";
-  version = "1.3.0";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "defnull";
     repo = "multipart";
     tag = "v${version}";
-    hash = "sha256-6vlyoi4nayZOKyfO4jbKNzUy7G6K7mySYzkqfp+45O4=";
+    hash = "sha256-kLiOK6ovW3ki1CONXVQZCJw/U3K1AoR6rrmJUstwZOw=";
   };
 
   build-system = [ flit-core ];
