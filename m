From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] octavePackages.symbolic: 3.2.1 -> 3.2.2
Date: Mon, 17 Aug 2026 00:25:08 +0000
Message-ID: <553477.patch.ee8cdcc1de06@nixpkgs.nixlore.dev>
In-Reply-To: <553477@nixpkgs.nixlore.dev>
References: <553477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553477/commits/ee8cdcc1de06200c63081c5f5e722f704c30f49e
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/symbolic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/symbolic/default.nix b/pkgs/development/octave-modules/symbolic/default.nix
index b2dcc583c88e..192de2826a52 100644
--- a/pkgs/development/octave-modules/symbolic/default.nix
+++ b/pkgs/development/octave-modules/symbolic/default.nix
@@ -19,13 +19,13 @@ let
 in
 buildOctavePackage rec {
   pname = "symbolic";
-  version = "3.2.1";
+  version = "3.2.2";
 
   src = fetchFromGitHub {
     owner = "cbm755";
     repo = "octsympy";
     tag = "v${version}";
-    hash = "sha256-H2242+1zlke4aLoS3gsHpDfopM5oSZ4IpVR3+xxQ0Dc=";
+    hash = "sha256-7SrTLb2DNeBIDC3yHRs+/ttSR/tCDhBD9lXCHuue6fw=";
   };
 
   propagatedBuildInputs = [ pythonEnv ];
