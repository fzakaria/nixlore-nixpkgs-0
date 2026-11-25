From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devcontainer: 0.90.0 -> 0.91.0
Date: Wed, 25 Nov 2026 18:58:16 +0000
Message-ID: <593231.patch.e42a925e4341@nixpkgs.nixlore.dev>
In-Reply-To: <593231@nixpkgs.nixlore.dev>
References: <593231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593231/commits/e42a925e4341c8238df7784d44df0b1116d377ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devcontainer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/devcontainer/package.nix b/pkgs/by-name/de/devcontainer/package.nix
index c84b747c580f..c779bf2efaa2 100644
--- a/pkgs/by-name/de/devcontainer/package.nix
+++ b/pkgs/by-name/de/devcontainer/package.nix
@@ -16,13 +16,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "devcontainer";
-  version = "0.90.0";
+  version = "0.91.0";
 
   src = fetchFromGitHub {
     owner = "devcontainers";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-s5wVysC33eNVX0yeW0HAKhOCT8VA4eG+6zz4ns8p6SM=";
+    hash = "sha256-QarNe2+122909q4io0WfMRqg2ppD3f6Q+NzTSkFVGzc=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
