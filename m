From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-hostname: 0-unstable-2026-02-04 -> 0-unstable-2026-02-10
Date: Wed, 11 Feb 2026 21:44:32 +0000
Message-ID: <489551.patch.ad9fb2306907@nixpkgs.nixlore.dev>
In-Reply-To: <489551@nixpkgs.nixlore.dev>
References: <489551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489551/commits/ad9fb2306907e7b274b2fbc1cf2e0bcbd64d5df1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-hostname/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-hostname/package.nix b/pkgs/by-name/uu/uutils-hostname/package.nix
index 4d81cbc84833..a4153183bce2 100644
--- a/pkgs/by-name/uu/uutils-hostname/package.nix
+++ b/pkgs/by-name/uu/uutils-hostname/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-hostname";
-  version = "0-unstable-2026-02-04";
+  version = "0-unstable-2026-02-10";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "hostname";
-    rev = "d79af67c4bc7b431de0e0c7058af2602396f6e39";
-    hash = "sha256-KjVt3KE0OdX8bBqFxd2B48Vf0nrg5jKix2JkjazU0+c=";
+    rev = "217d1bce696197b13beab7a60dbb99609933a179";
+    hash = "sha256-E50v5IQQNdBiejxrJPwnoBR/V3Qrm8eg+hki2qadlxQ=";
   };
 
-  cargoHash = "sha256-PYux+7DU0LS0ugLKKr1S65XMmugZyK+FlWJkWKd+C4w=";
+  cargoHash = "sha256-aE/XXf+tIRSiiixdLmAxPgRVwBsbk4L2grwOFlydMx4=";
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version=branch" ];
