From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marktext: 0.17.1-unstable-2024-06-10 -> 0.17.0-unstable-2025-11-19
Date: Tue, 25 Nov 2025 09:10:30 +0000
Message-ID: <464853.patch.466be6ebf20b@nixpkgs.nixlore.dev>
In-Reply-To: <464853@nixpkgs.nixlore.dev>
References: <464853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464853/commits/466be6ebf20ba1ad7fb65a9f9180a7d4c1e2b3d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marktext/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/marktext/package.nix b/pkgs/by-name/ma/marktext/package.nix
index fc418ea69c26..3c6035d47174 100644
--- a/pkgs/by-name/ma/marktext/package.nix
+++ b/pkgs/by-name/ma/marktext/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "marktext";
-  version = "0.17.1-unstable-2024-06-10";
+  version = "0.17.0-unstable-2025-11-19";
 
   src = fetchFromGitHub {
     owner = "marktext";
     repo = "marktext";
-    rev = "11c8cc1e1929a7975df39fa5f4503130fef53547";
-    hash = "sha256-5PIOTg4/RBave/b3CArQSLvmA64ME9++3O1JT4lgKm0=";
+    rev = "aa71e33e07845419533d767ad0d260a7c267cec7";
+    hash = "sha256-c/MxYGFFCfC5KcvtBYuxSqeZ4WuAq5zPuBfYqXczicU=";
     postFetch = ''
       cd $out
       patch -p1 < ${./0001-update-electron.patch}
