From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qoi: 0-unstable-2025-11-13 -> 0-unstable-2026-02-04
Date: Fri, 13 Feb 2026 06:13:35 +0000
Message-ID: <490020.patch.2f84270b7a9b@nixpkgs.nixlore.dev>
In-Reply-To: <490020@nixpkgs.nixlore.dev>
References: <490020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490020/commits/2f84270b7a9bc01c2d8dd8fa2317b92411738ceb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qoi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qo/qoi/package.nix b/pkgs/by-name/qo/qoi/package.nix
index e3fb2e90107f..2bbce98bac03 100644
--- a/pkgs/by-name/qo/qoi/package.nix
+++ b/pkgs/by-name/qo/qoi/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qoi";
-  version = "0-unstable-2025-11-13"; # no upstream version yet.
+  version = "0-unstable-2026-02-04"; # no upstream version yet.
 
   src = fetchFromGitHub {
     owner = "phoboslab";
     repo = "qoi";
-    rev = "44b233a95eda82fbd2e39a269199b73af0f4c4c3";
-    hash = "sha256-W5JG9Nz4NI2KZmUEtxEiGH7oxfAzEIaUyXTbSB25hZw=";
+    rev = "a2f3ab61bc1f3271aad699abc47653df36162bbc";
+    hash = "sha256-NLvePFZGTWlY+fDInLqnLriUTyBfh0koHQwik917vQY=";
   };
 
   patches = [
