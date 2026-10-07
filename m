From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp: 18.8.0 -> 18.8.3
Date: Wed, 07 Oct 2026 21:20:31 +0000
Message-ID: <571503.patch.4ad3ac1e40f9@nixpkgs.nixlore.dev>
In-Reply-To: <571503@nixpkgs.nixlore.dev>
References: <571503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571503/commits/4ad3ac1e40f999176afbd9c345d53803c15dacda
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v18.8.3

Assisted-By: OpenAI Codex GPT-6 Luna low in omp
---
 pkgs/by-name/om/omp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index c64249f86e65..b18e6da70c36 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -32,7 +32,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "18.8.0";
+  version = "18.8.3";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -41,12 +41,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zPfcmt2BISk29Jja9g7EEphLdOukzGKSBvxL4RB0KyY=";
+    hash = "sha256-2uFTMo3ooykkyVotKvBs51Rs35wqGk0XF/J48DDhUN4=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-Fwk9fVhPEVhZfjYjWHf6JbSlHhuwVrOitn3NhwMaC64=";
+    hash = "sha256-1cc0jmWLgH5X8V6wzwJkRyw6lQ92q53HMovCwbARnOg=";
   };
 
   postPatch = ''
