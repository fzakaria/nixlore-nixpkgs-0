From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] claude-code: add note for update version
Date: Tue, 25 Nov 2025 06:10:08 +0000
Message-ID: <464816.patch.3697d3ec80b8@nixpkgs.nixlore.dev>
In-Reply-To: <464816@nixpkgs.nixlore.dev>
References: <464816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464816/commits/3697d3ec80b88d682a37f8c14dc42dc3bf9065e6
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-code/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index c3df79dc617f..25087ac34cd4 100644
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
   version = "2.0.53";
 
   src = fetchzip {
