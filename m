From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-09-12 -> 2026-10-01
Date: Thu, 01 Oct 2026 13:22:36 +0000
Message-ID: <569028.patch.6f975e22ac97@nixpkgs.nixlore.dev>
In-Reply-To: <569028@nixpkgs.nixlore.dev>
References: <569028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569028/commits/6f975e22ac97b8169767ee9f34a437f37d33c2d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 64651e1e2e46..db587ad73c74 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-09-12";
+  version = "2026-10-01";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-DLXpEfd1B0pwCXWvTBwE122JEHnW2QW/st57YFE4vD4=";
+    hash = "sha256-Be46QtC/ovgrLNmsnCotsTKFhNDCWgwkJhcmaunzZiU=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
