From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] octavePackages.symbolic: Update to newest commit
Date: Mon, 17 Aug 2026 00:25:09 +0000
Message-ID: <553477.patch.1667b4b582ba@nixpkgs.nixlore.dev>
In-Reply-To: <553477@nixpkgs.nixlore.dev>
References: <553477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553477/commits/1667b4b582bab6751b13e5935d9955cc44c2c254
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/symbolic/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/octave-modules/symbolic/default.nix b/pkgs/development/octave-modules/symbolic/default.nix
index 192de2826a52..08dc788122c0 100644
--- a/pkgs/development/octave-modules/symbolic/default.nix
+++ b/pkgs/development/octave-modules/symbolic/default.nix
@@ -17,15 +17,15 @@ let
   ]);
 
 in
-buildOctavePackage rec {
+buildOctavePackage {
   pname = "symbolic";
   version = "3.2.2";
 
   src = fetchFromGitHub {
     owner = "cbm755";
     repo = "octsympy";
-    tag = "v${version}";
-    hash = "sha256-7SrTLb2DNeBIDC3yHRs+/ttSR/tCDhBD9lXCHuue6fw=";
+    rev = "0206197f77f6663720a0510c761110abeb2041cd";
+    hash = "sha256-P9E0ZgB06Y/bvYCWD7W9kYZVWfZPWyBKnXw+X5H4yLI=";
   };
 
   propagatedBuildInputs = [ pythonEnv ];
