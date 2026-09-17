From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] far2l: 2.9.0-unstable-06-09-2026 -> _2.9.0-unstable-2026-09-08
Date: Thu, 17 Sep 2026 17:13:26 +0000
Message-ID: <564291.patch.f7d5fd0ed147@nixpkgs.nixlore.dev>
In-Reply-To: <564291@nixpkgs.nixlore.dev>
References: <564291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564291/commits/f7d5fd0ed14735f6606c5c27fefee00fa9148313
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/far2l/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
index bccdd5dc67c3..7b462b849186 100644
--- a/pkgs/by-name/fa/far2l/package.nix
+++ b/pkgs/by-name/fa/far2l/package.nix
@@ -46,13 +46,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "far2l";
-  version = "2.9.0-unstable-06-09-2026";
+  version = "_2.9.0-unstable-2026-09-08";
 
   src = fetchFromGitHub {
     owner = "elfmz";
     repo = "far2l";
-    rev = "1d45c50547f4459c13f3613cb89b09bf8d6139b1";
-    hash = "sha256-/AxtL7L6YYKFrtdsUXiBQ1ljuqCBymkdajeMB2xlVrM=";
+    rev = "8afb44570f29cae97ab637e8d7432c1e7354565f";
+    hash = "sha256-M4kUBTdNn01B56GLANrWsxR7Q2P0s3k1iOxtiLHbFAs=";
   };
 
   nativeBuildInputs = [
