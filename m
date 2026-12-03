From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pffft: 1.3.1 -> 1.3.2
Date: Thu, 03 Dec 2026 06:22:10 +0000
Message-ID: <596926.patch.24961cf16345@nixpkgs.nixlore.dev>
In-Reply-To: <596926@nixpkgs.nixlore.dev>
References: <596926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596926/commits/24961cf16345ad6ed3fb4eb08f6d0de2f896561b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pffft/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pf/pffft/package.nix b/pkgs/by-name/pf/pffft/package.nix
index 905b40d19661..3cdde9e06763 100644
--- a/pkgs/by-name/pf/pffft/package.nix
+++ b/pkgs/by-name/pf/pffft/package.nix
@@ -8,14 +8,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pffft";
-  version = "1.3.1";
+  version = "1.3.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "marton78";
     repo = "pffft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sJHUnIb7i01ysSpx7vT2b5xDsqhbJh0CeLoUzVRhGUM=";
+    hash = "sha256-tvTVRUSYOhTcO7mNU0jyd5UNbXDgQ4u8B9ksMw06H0w=";
   };
 
   nativeBuildInputs = [ cmake ];
