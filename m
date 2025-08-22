From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] klee: 3.1 -> 3.1-unstable-2025-07-11
Date: Fri, 22 Aug 2025 16:54:53 +0000
Message-ID: <435927.patch.bcaf8667d8b9@nixpkgs.nixlore.dev>
In-Reply-To: <435927@nixpkgs.nixlore.dev>
References: <435927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435927/commits/bcaf8667d8b906aaf8789b5726b090f0f10e4544
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/klee/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
index fd618fec2026..c44cf44f5209 100644
--- a/pkgs/applications/science/logic/klee/default.nix
+++ b/pkgs/applications/science/logic/klee/default.nix
@@ -60,13 +60,13 @@ let
 in
 llvmPackages.stdenv.mkDerivation rec {
   pname = "klee";
-  version = "3.1";
+  version = "3.1-unstable-2025-07-11";
 
   src = fetchFromGitHub {
     owner = "klee";
     repo = "klee";
-    rev = "v${version}";
-    hash = "sha256-5js1N8qVF0lCkahSU3ojT7+p/a9IaUpPWhIyFHEzqto=";
+    rev = "1c9fbc1013a6000b39615cc9a5aba83e43a4bf75";
+    hash = "sha256-D93T0mBBrIhQTS42ScUHPrMoqCI55Y6Yp7snLmlriQM=";
   };
 
   nativeBuildInputs = [ cmake ];
