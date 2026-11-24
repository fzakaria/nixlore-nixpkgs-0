From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] arnis: 3.4.0 -> 3.5.0
Date: Tue, 24 Nov 2026 08:03:38 +0000
Message-ID: <592468.patch.64112a26757d@nixpkgs.nixlore.dev>
In-Reply-To: <592468@nixpkgs.nixlore.dev>
References: <592468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592468/commits/64112a26757d936914aad9d3c0fecc0bdfeb52d9
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arnis/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/arnis/package.nix b/pkgs/by-name/ar/arnis/package.nix
index 98b19a9d79e6..d175564f6efc 100644
--- a/pkgs/by-name/ar/arnis/package.nix
+++ b/pkgs/by-name/ar/arnis/package.nix
@@ -16,17 +16,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "arnis";
-  version = "3.4.0";
+  version = "3.5.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "louis-e";
     repo = "arnis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oD61x47w1s8fzFYyzA7/NbIR0J7TXDiPnO71JjuQjF4=";
+    hash = "sha256-nKkVIzSdcmT/2+ttZodQ/zqWgmECLinZzkuf5HvVnKI=";
   };
 
-  cargoHash = "sha256-+1S3RVZTFSkmw3FzS+h/Kiy/l4JhSGt8OreHQ6FfT9o=";
+  cargoHash = "sha256-m8sFlnHSKCIxjriyQF97+noti/esfAU4t1xn7ukG+8g=";
 
   env.AWS_LC_SYS_USE_SYSTEM = true;
 
