From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] devcontainer: 0.91.0 -> 0.92.0
Date: Thu, 10 Dec 2026 17:37:01 +0000
Message-ID: <600436.patch.29132d38754c@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/29132d38754cfd37bacf708913eb700c2678fef5
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devcontainer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/devcontainer/package.nix b/pkgs/by-name/de/devcontainer/package.nix
index a72b6ef90d09..a526d24612d1 100644
--- a/pkgs/by-name/de/devcontainer/package.nix
+++ b/pkgs/by-name/de/devcontainer/package.nix
@@ -16,18 +16,18 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "devcontainer";
-  version = "0.91.0";
+  version = "0.92.0";
 
   src = fetchFromGitHub {
     owner = "devcontainers";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QarNe2+122909q4io0WfMRqg2ppD3f6Q+NzTSkFVGzc=";
+    hash = "sha256-bCMWFmwcnje9JrBZVxOkw6JEkgpEPw6+zXN1bcw/ATA=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-uShY5UJXgV+07jMulTmngJ5U4cVm7exKtS/79YIhe7A=";
+    hash = "sha256-iWbaBlly/1L8Jz+s5bTcdeN4vld9SnrGqVQqrJIkUZw=";
   };
 
   nativeBuildInputs = [
