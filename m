From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lrdf: use tag / convert to sri hash
Date: Fri, 04 Dec 2026 17:38:01 +0000
Message-ID: <597584.patch.97052c267617@nixpkgs.nixlore.dev>
In-Reply-To: <597584@nixpkgs.nixlore.dev>
References: <597584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597584/commits/97052c2676173dc88405b15b7cec1130547cca6f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lr/lrdf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lr/lrdf/package.nix b/pkgs/by-name/lr/lrdf/package.nix
index f4b0ebb82507..fd8a4483eff6 100644
--- a/pkgs/by-name/lr/lrdf/package.nix
+++ b/pkgs/by-name/lr/lrdf/package.nix
@@ -18,8 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "swh";
     repo = "LRDF";
-    rev = "v${finalAttrs.version}";
-    sha256 = "00wzkfb8y0aqd519ypz067cq099dpc89w69zw8ln39vl6f9x2pd4";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pF3RkzN0p2Ep4j8ZnhC7LSWA2THgX59CaVgBj5abnwM=";
   };
 
   postPatch = lib.optionalString doCheck ''
