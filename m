From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/53] claude-code: add note for update version
Date: Mon, 23 Mar 2026 07:09:04 +0000
Message-ID: <502444.patch.d683f226e5a1@nixpkgs.nixlore.dev>
In-Reply-To: <502444@nixpkgs.nixlore.dev>
References: <502444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502444/commits/d683f226e5a12bf5902787077d5d82b0b3d02965
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3697d3ec80b88d682a37f8c14dc42dc3bf9065e6)
---
 pkgs/by-name/cl/claude-code/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index fb12d6c86727..e778d149ef0a 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -7,6 +7,10 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "claude-code";
+  # NOTE: Use the following command to update the package
+  # ```sh
+  # nix-shell maintainers/scripts/update.nix --argstr commit true --argstr package vscode-extensions.anthropic.claude-code && nix-shell maintainers/scripts/update.nix --argstr commit true --argstr package claude-code
+  # ```
   version = "2.1.25";
 
   src = fetchzip {
