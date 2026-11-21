From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] release-haskell.nix: add idris job for now
Date: Sat, 21 Nov 2026 12:32:00 +0000
Message-ID: <591265.patch.1a2867ba2452@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/1a2867ba2452b692c3e2eb2d7651d8a6489121d8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No clue why this hadn't been added before?!
---
 pkgs/top-level/release-haskell.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 337d31e81b68..9a01683401cb 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -286,6 +286,7 @@ let
         hscolour
         hugs
         icepeak
+        idris
         ihaskell
         jacinda
         jl
