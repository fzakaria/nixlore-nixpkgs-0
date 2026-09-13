From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] pnpm: point alias to pnpm_12
Date: Sun, 13 Sep 2026 16:01:19 +0000
Message-ID: <562930.patch.66aa9e1159c0@nixpkgs.nixlore.dev>
In-Reply-To: <562930@nixpkgs.nixlore.dev>
References: <562930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562930/commits/66aa9e1159c0cebd0ef9ab98bd1e0803dc0cd947
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/pnpm/pnpm-workspaces/default.nix | 2 +-
 pkgs/top-level/all-packages.nix            | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/test/pnpm/pnpm-workspaces/default.nix b/pkgs/test/pnpm/pnpm-workspaces/default.nix
index d856d03f6796..a4beae7a283a 100644
--- a/pkgs/test/pnpm/pnpm-workspaces/default.nix
+++ b/pkgs/test/pnpm/pnpm-workspaces/default.nix
@@ -18,7 +18,7 @@ let
         inherit (finalAttrs) src pnpmWorkspaces;
         inherit pnpm;
         fetcherVersion = 4;
-        hash = "sha256-dIp6CNh1Kn4aqJWku1G/FUdn/u+epzhqlqwnAkB2uW0=";
+        hash = "sha256-90OkzjIFr/JnjBBxdpM2sT185Yk+gWlLaxZ+eb64LDQ=";
       };
 
       pnpmWorkspaces = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1146b8e5882d..a82aef213d39 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2736,7 +2736,7 @@ with pkgs;
     pnpm_11
     pnpm_12
     ;
-  pnpm = pnpm_11;
+  pnpm = pnpm_12;
 
   inherit (callPackages ../build-support/node/fetch-pnpm-deps { })
     fetchPnpmDeps
