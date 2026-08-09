From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dealii: 9.7.1 -> 9.8.0
Date: Sun, 09 Aug 2026 21:10:19 +0000
Message-ID: <550906.patch.2a3f8c8ec019@nixpkgs.nixlore.dev>
In-Reply-To: <550906@nixpkgs.nixlore.dev>
References: <550906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550906/commits/2a3f8c8ec0198e64d95545c78ff6e79d5b3bf380
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dealii/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/dealii/package.nix b/pkgs/by-name/de/dealii/package.nix
index aa3af4742cfc..7bb66e30625f 100644
--- a/pkgs/by-name/de/dealii/package.nix
+++ b/pkgs/by-name/de/dealii/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dealii";
-  version = "9.7.1";
+  version = "9.8.0";
 
   src = fetchFromGitHub {
     owner = "dealii";
     repo = "dealii";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hy7Z9DUcSv/k5UU5TOfYzCIEiKXBZZEUrRnJ7jN1gus=";
+    hash = "sha256-TivjhIy2IVcyQqS42d7Tnp2pFnrD0UWa9RLgRHUnIFc=";
   };
 
   nativeBuildInputs = [ cmake ];
