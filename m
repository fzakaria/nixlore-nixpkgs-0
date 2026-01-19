From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.symbolic: 3.2.1 -> 3.2.2
Date: Mon, 19 Jan 2026 21:29:18 +0000
Message-ID: <481764.patch.fe29dc984f73@nixpkgs.nixlore.dev>
In-Reply-To: <481764@nixpkgs.nixlore.dev>
References: <481764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481764/commits/fe29dc984f73fa635ee1debf80b491964290194a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/symbolic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/symbolic/default.nix b/pkgs/development/octave-modules/symbolic/default.nix
index a0cb08f121c6..41592ceb4ee9 100644
--- a/pkgs/development/octave-modules/symbolic/default.nix
+++ b/pkgs/development/octave-modules/symbolic/default.nix
@@ -15,13 +15,13 @@ let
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
