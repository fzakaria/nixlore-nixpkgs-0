From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyperrogue: 13.1o -> 13.1p
Date: Sun, 08 Nov 2026 20:32:21 +0000
Message-ID: <585092.patch.dc85a9cb9f17@nixpkgs.nixlore.dev>
In-Reply-To: <585092@nixpkgs.nixlore.dev>
References: <585092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585092/commits/dc85a9cb9f173eb498b22205169ff66596937112
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyperrogue/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyperrogue/package.nix b/pkgs/by-name/hy/hyperrogue/package.nix
index 8d399cbccd66..f65261bf06f2 100644
--- a/pkgs/by-name/hy/hyperrogue/package.nix
+++ b/pkgs/by-name/hy/hyperrogue/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hyperrogue";
-  version = "13.1o";
+  version = "13.1p";
 
   src = fetchFromGitHub {
     owner = "zenorogue";
     repo = "hyperrogue";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-kbkUUpx4gcHUuT/pg0d2zfNnT9TOlmdhcOD36LE2U7s=";
+    sha256 = "sha256-Wfyak/mSgaN71H8WOy6r8DvVP7JJhRaXGfPejzGWl+U=";
   };
 
   env = {
