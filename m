From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter: enable structuredAttrs
Date: Sat, 17 Oct 2026 00:20:29 +0000
Message-ID: <575049.patch.94e78b90037d@nixpkgs.nixlore.dev>
In-Reply-To: <575049@nixpkgs.nixlore.dev>
References: <575049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575049/commits/94e78b90037db15870db7d50f46d454a39659e90
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
index ebd2c362f222..54d742bd8616 100644
--- a/pkgs/by-name/tr/tree-sitter/package.nix
+++ b/pkgs/by-name/tr/tree-sitter/package.nix
@@ -137,6 +137,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tree-sitter";
   version = "0.26.11";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "tree-sitter";
     repo = "tree-sitter";
