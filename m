From: "Tom McLaughlin" <pyro777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update pkgs/by-name/co/coq-lsp/package.nix
Date: Fri, 19 Sep 2025 08:14:49 +0000
Message-ID: <444262.patch.de7810f3cc62@nixpkgs.nixlore.dev>
In-Reply-To: <444262@nixpkgs.nixlore.dev>
References: <444262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444262/commits/de7810f3cc62abf8551c8f5fd0dd088ea58443d4
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/co/coq-lsp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coq-lsp/package.nix b/pkgs/by-name/co/coq-lsp/package.nix
index 9f0124a262e6..d6d9bff99c48 100644
--- a/pkgs/by-name/co/coq-lsp/package.nix
+++ b/pkgs/by-name/co/coq-lsp/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
       error reporting, completion, and incremental compilation for Coq files.
     '';
     homepage = "https://github.com/ejgallego/coq-lsp";
-    changelog = "https://github.com/ejgallego/coq-lsp/blob/0.2.3+8.20/CHANGES.md";
+    changelog = "https://github.com/ejgallego/coq-lsp/blob/${finalAttrs.src.rev}/CHANGES.md";
     license = licenses.lgpl21Only;
     maintainers = with maintainers; [ thomasjm ];
     platforms = platforms.unix;
