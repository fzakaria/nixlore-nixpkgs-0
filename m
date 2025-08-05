From: "dtgagnon" <82989011+dtgagnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: 0.11.0 -> 0.11.2
Date: Tue, 05 Aug 2025 21:28:17 +0000
Message-ID: <431270.patch.d4582464bc52@nixpkgs.nixlore.dev>
In-Reply-To: <431270@nixpkgs.nixlore.dev>
References: <431270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431270/commits/d4582464bc52ed02bcb653ee0435ae908aa542e2
X-GitHub-Login: dtgagnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appears to have fixed checkPhase build failures introduced with the merging of 0.11.0 (PR#431235).
---
 pkgs/by-name/ol/ollama/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index a0c2d6afabb7..7f22c353bd15 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -116,13 +116,13 @@ in
 goBuild (finalAttrs: {
   pname = "ollama";
   # don't forget to invalidate all hashes each update
-  version = "0.11.0";
+  version = "0.11.2";
 
   src = fetchFromGitHub {
     owner = "ollama";
     repo = "ollama";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-po7BxJAj9eOpOaXsLDmw6/1RyjXPtXza0YUv0pVojZ0=";
+    hash = "sha256-NZaaCR6nD6YypelnlocPn/43tpUz0FMziAlPvsdCb44=";
     fetchSubmodules = true;
   };
 
