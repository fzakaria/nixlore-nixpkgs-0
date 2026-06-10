From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highscore-stella: 0-unstable-2026-06-01 -> 0-unstable-2026-06-27
Date: Wed, 10 Jun 2026 07:45:37 +0000
Message-ID: <530253.patch.1b3922dbda6c@nixpkgs.nixlore.dev>
In-Reply-To: <530253@nixpkgs.nixlore.dev>
References: <530253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530253/commits/1b3922dbda6c16b94a9d926399e4614156246f12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-stella/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-stella/package.nix b/pkgs/by-name/hi/highscore-stella/package.nix
index 7a11fe7c7ef2..e9d9331b4c0f 100644
--- a/pkgs/by-name/hi/highscore-stella/package.nix
+++ b/pkgs/by-name/hi/highscore-stella/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-stella";
-  version = "0-unstable-2026-06-01";
+  version = "0-unstable-2026-06-27";
 
   src = fetchFromGitHub {
     owner = "highscore-emu";
     repo = "stella";
-    rev = "f1572c44150d1e772e4d1f4e6ff4284ac8609905";
-    hash = "sha256-ly5jkz6LewoZXon2z77EdPnnGqnp4cbTQQuJsRffuxg=";
+    rev = "c68db640e50a9c88b3d01ad9e8470dc1e112c496";
+    hash = "sha256-7h6zLnpj0TikPmvr7Lrx5HvQRUmXjslQJXTSSU1CZgA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/os/highscore";
