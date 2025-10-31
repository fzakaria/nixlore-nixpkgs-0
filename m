From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] issue2md: add `ldflags`
Date: Fri, 31 Oct 2025 12:15:26 +0000
Message-ID: <457223.patch.da95be339451@nixpkgs.nixlore.dev>
In-Reply-To: <457223@nixpkgs.nixlore.dev>
References: <457223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457223/commits/da95be33945199e317f18a47fda81879aa397aa0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context:
- https://github.com/NixOS/nixpkgs/pull/456918#discussion_r2479429015
- https://github.com/NixOS/nixpkgs/issues/346380
---
 pkgs/by-name/is/issue2md/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/is/issue2md/package.nix b/pkgs/by-name/is/issue2md/package.nix
index 8ccd32577397..947f354f96e4 100644
--- a/pkgs/by-name/is/issue2md/package.nix
+++ b/pkgs/by-name/is/issue2md/package.nix
@@ -17,6 +17,10 @@ buildGoModule (finalAttrs: {
 
   vendorHash = null;
 
+  ldflags = [
+    "-s"
+  ];
+
   meta = {
     description = "CLI tool to convert GitHub issue into Markdown file";
     homepage = "https://github.com/bigwhite/issue2md";
