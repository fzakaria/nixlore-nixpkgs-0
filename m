From: "Daniel Drack" <daniel.drack@fullstacks.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] copybara: 20261026 -> 20261116
Date: Fri, 20 Nov 2026 13:21:19 +0000
Message-ID: <590858.patch.4205e806170b@nixpkgs.nixlore.dev>
In-Reply-To: <590858@nixpkgs.nixlore.dev>
References: <590858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590858/commits/4205e806170b4c99208f0a0f96f2991389481a78
X-GitHub-Login: DrackThor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/google/copybara/releases/tag/v20261116

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/co/copybara/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/copybara/package.nix b/pkgs/by-name/co/copybara/package.nix
index f577704c39fe..86544fda8ed5 100644
--- a/pkgs/by-name/co/copybara/package.nix
+++ b/pkgs/by-name/co/copybara/package.nix
@@ -14,14 +14,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "copybara";
-  version = "20261026";
+  version = "20261116";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://github.com/google/copybara/releases/download/v${finalAttrs.version}/copybara_deploy.jar";
-    hash = "sha256-GWnzQXqnUyJrU4EnBbGrKj+VZOS5ZMCw97a3HHVIiSM=";
+    hash = "sha256-UMOwFXdw866OaGvovu5ZrsitUlLSWc0nfW0rjhjRsGY=";
   };
 
   nativeBuildInputs = [
