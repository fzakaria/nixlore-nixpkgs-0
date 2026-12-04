From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] far2l: 2.9.1-unstable-2026-10-27 -> 2.9.1-unstable-2026-11-29
Date: Fri, 04 Dec 2026 20:21:18 +0000
Message-ID: <597633.patch.b4e8648ae731@nixpkgs.nixlore.dev>
In-Reply-To: <597633@nixpkgs.nixlore.dev>
References: <597633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597633/commits/b4e8648ae731b2856ed17369cebad5a68ca2c513
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/far2l/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
index 4de2e77c8961..a701f16b0bac 100644
--- a/pkgs/by-name/fa/far2l/package.nix
+++ b/pkgs/by-name/fa/far2l/package.nix
@@ -46,13 +46,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "far2l";
-  version = "2.9.1-unstable-2026-10-27";
+  version = "2.9.1-unstable-2026-11-29";
 
   src = fetchFromGitHub {
     owner = "elfmz";
     repo = "far2l";
-    rev = "1bd345fe9708f94e03209bd443c2ca2303b39c25";
-    hash = "sha256-0898sWltJcgupef3xvazb6e2z9s/XrS8z1XRtdGsXzM=";
+    rev = "e4065a99609fca730e4a8de57424a58ee83c22de";
+    hash = "sha256-S5mYcEtEtjnbexsq9oZwfnBSn/fCUpUgfy9mgVy0oLw=";
   };
 
   nativeBuildInputs = [
