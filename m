From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uftpd: 2.15 -> 2.16
Date: Sun, 21 Jun 2026 12:55:50 +0000
Message-ID: <533906.patch.e0d21c4dcd24@nixpkgs.nixlore.dev>
In-Reply-To: <533906@nixpkgs.nixlore.dev>
References: <533906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533906/commits/e0d21c4dcd24145d4e22feb7552aef87cb1bac5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uf/uftpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uf/uftpd/package.nix b/pkgs/by-name/uf/uftpd/package.nix
index bfaa08caf2d8..9b52c9e68b57 100644
--- a/pkgs/by-name/uf/uftpd/package.nix
+++ b/pkgs/by-name/uf/uftpd/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uftpd";
-  version = "2.15";
+  version = "2.16";
 
   src = fetchFromGitHub {
     owner = "troglobit";
     repo = "uftpd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-+y1eRPUgYf5laRFIDD1XOEfonPP8QMJNCSkmHlXIjdY=";
+    hash = "sha256-Fk/YwTqtFSnR6EeObAcZdUume2xK0wd6EOPSJpOwMTg=";
   };
 
   nativeBuildInputs = [
