From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] far2l: _2.9.0-unstable-2026-09-08 -> _2.9.0-unstable-2026-09-27
Date: Mon, 28 Sep 2026 01:23:06 +0000
Message-ID: <567714.patch.3ce89943e584@nixpkgs.nixlore.dev>
In-Reply-To: <567714@nixpkgs.nixlore.dev>
References: <567714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567714/commits/3ce89943e5845717b1c2ac4f3a3e404f7c0fe5b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/far2l/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
index 7b462b849186..284aac2296f0 100644
--- a/pkgs/by-name/fa/far2l/package.nix
+++ b/pkgs/by-name/fa/far2l/package.nix
@@ -46,13 +46,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "far2l";
-  version = "_2.9.0-unstable-2026-09-08";
+  version = "_2.9.0-unstable-2026-09-27";
 
   src = fetchFromGitHub {
     owner = "elfmz";
     repo = "far2l";
-    rev = "8afb44570f29cae97ab637e8d7432c1e7354565f";
-    hash = "sha256-M4kUBTdNn01B56GLANrWsxR7Q2P0s3k1iOxtiLHbFAs=";
+    rev = "c12197bceb57b645dcbac99af6c51be815cb756b";
+    hash = "sha256-AzwG4w++mu/5XeURQ86xu6HfXpFlc5VuK9CbMx6kPBU=";
   };
 
   nativeBuildInputs = [
