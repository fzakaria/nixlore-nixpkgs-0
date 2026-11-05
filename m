From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nvidia-cudnn-frontend: 1.32.1 -> 1.32.2
Date: Thu, 05 Nov 2026 18:45:53 +0000
Message-ID: <583735.patch.587f1665aa55@nixpkgs.nixlore.dev>
In-Reply-To: <583735@nixpkgs.nixlore.dev>
References: <583735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583735/commits/587f1665aa55f9f09253e46abaec54d352d1ca7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/packages/cudnn-frontend/package.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
index 6c10d509015c..e0fb4a429c05 100644
--- a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
@@ -35,13 +35,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
 
   pname = "cudnn-frontend";
-  version = "1.32.1";
+  version = "1.32.2";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cudnn-frontend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GbaH5ARCZq7AAt7EPhClCLBNtXV7zgnEWdWTIMupUnc=";
+    hash = "sha256-EIGwOwgDzuDKzt1W3O7RzUfbx/bVch9SvRv4nvFmbDY=";
   };
 
   # nlohmann_json should be the only vendored dependency.
