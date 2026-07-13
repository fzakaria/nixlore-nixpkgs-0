From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbacktrace: 0-unstable-2026-05-03 -> 0-unstable-2026-07-06
Date: Mon, 13 Jul 2026 10:32:37 +0000
Message-ID: <541381.patch.db2320eacc9c@nixpkgs.nixlore.dev>
In-Reply-To: <541381@nixpkgs.nixlore.dev>
References: <541381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541381/commits/db2320eacc9c09b5ef20ddc4f7278f6d3d9139f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbacktrace/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libbacktrace/package.nix b/pkgs/by-name/li/libbacktrace/package.nix
index 8ae11fe8a786..a2e51afd21d7 100644
--- a/pkgs/by-name/li/libbacktrace/package.nix
+++ b/pkgs/by-name/li/libbacktrace/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation {
   pname = "libbacktrace";
-  version = "0-unstable-2026-05-03";
+  version = "0-unstable-2026-07-06";
 
   src = fetchFromGitHub {
     owner = "ianlancetaylor";
     repo = "libbacktrace";
-    rev = "96664e69b1ecdb76e824be1d9e8f475b76dd08cf";
-    hash = "sha256-+tV6W8SnFWKweAASvFfb+i6bz73ssVGikNhVpq3YbT4=";
+    rev = "6f8310e238fc3ce68f42f391cbe93fd156bb2c23";
+    hash = "sha256-3FKgYcZXYYS9d9i7/PFslaDBZZVcr3Ud8pzMpYhsgbc=";
   };
 
   patches = [
