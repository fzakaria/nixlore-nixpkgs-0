From: "Zhaolun Yin" <yinzhaolun2012@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] minesweeper-tui: enable strict dependencies
Date: Wed, 19 Aug 2026 12:55:56 +0000
Message-ID: <554299.patch.f3aa4501c4e0@nixpkgs.nixlore.dev>
In-Reply-To: <554299@nixpkgs.nixlore.dev>
References: <554299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554299/commits/f3aa4501c4e0d076c66ddac0539652090b8e2669
X-GitHub-Login: ZhaolunYin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minesweeper-tui/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mi/minesweeper-tui/package.nix b/pkgs/by-name/mi/minesweeper-tui/package.nix
index b8b07aed979a..05f28b34019c 100644
--- a/pkgs/by-name/mi/minesweeper-tui/package.nix
+++ b/pkgs/by-name/mi/minesweeper-tui/package.nix
@@ -17,6 +17,9 @@ stdenv.mkDerivation {
     hash = "sha256-1cY1d3q6+/llsrLRN9UGodvNxXwbUDKuD2a5fxSCy20=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
   ];
