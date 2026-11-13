From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] z3: 5.3.3 -> 5.4.1
Date: Fri, 13 Nov 2026 05:44:25 +0000
Message-ID: <587518.patch.1cd1a3b5c5d8@nixpkgs.nixlore.dev>
In-Reply-To: <587518@nixpkgs.nixlore.dev>
References: <587518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587518/commits/1cd1a3b5c5d8d49696ef28673f901409b9e1d085
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/z3/z3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/z3/z3/package.nix b/pkgs/by-name/z3/z3/package.nix
index 7049029bd737..d9a36b942c88 100644
--- a/pkgs/by-name/z3/z3/package.nix
+++ b/pkgs/by-name/z3/z3/package.nix
@@ -28,13 +28,13 @@ assert
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "z3";
-  version = "5.3.3";
+  version = "5.4.1";
 
   src = fetchFromGitHub {
     owner = "Z3Prover";
     repo = "z3";
     rev = "z3-${finalAttrs.version}";
-    hash = "sha256-ScoCwTMULHhh+xurUzmad4PmdaaPbxT3uqR47t4V+5c=";
+    hash = "sha256-wac7ZB8HOFxcw5fdOfWu8wiMHFQ/z+dLMJE4Q32xbsI=";
   };
 
   strictDeps = true;
