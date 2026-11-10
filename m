From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vitejs: fix eval
Date: Tue, 10 Nov 2026 14:19:03 +0000
Message-ID: <586128.patch.1941cbbc83f3@nixpkgs.nixlore.dev>
In-Reply-To: <586128@nixpkgs.nixlore.dev>
References: <586128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586128/commits/1941cbbc83f369e0cce5250c179fc534304dcf0f
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vitejs/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vitejs/package.nix b/pkgs/by-name/vi/vitejs/package.nix
index c1829197c7ad..2d3482dc30bb 100644
--- a/pkgs/by-name/vi/vitejs/package.nix
+++ b/pkgs/by-name/vi/vitejs/package.nix
@@ -35,8 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
       src
       pnpmWorkspaces
       ;
-    fetcherVersion = 3;
-    hash = "sha256-02s37dcEvxFlaGO+RNxTMPuTV0/sx7hiX1Nzc3A/qro=";
+    pnpm = pnpm_10;
+    fetcherVersion = 5;
+    hash = "sha256-YyR1avmsfU0JhvJw7tr6nQN6cKRLKzDfMBmAn+4RNm0=";
   };
 
   buildPhase = ''
