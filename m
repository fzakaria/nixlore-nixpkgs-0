From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubo: 0.39.0 -> 0.40.1
Date: Fri, 06 Mar 2026 16:50:25 +0000
Message-ID: <497266.patch.bef8d20bb140@nixpkgs.nixlore.dev>
In-Reply-To: <497266@nixpkgs.nixlore.dev>
References: <497266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497266/commits/bef8d20bb140f9bc213b3fe987f8fc89af7d1f85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kubo/package.nix b/pkgs/by-name/ku/kubo/package.nix
index 6f3265922f2d..d5aa4dd71cce 100644
--- a/pkgs/by-name/ku/kubo/package.nix
+++ b/pkgs/by-name/ku/kubo/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule rec {
   pname = "kubo";
-  version = "0.39.0"; # When updating, also check if the repo version changed and adjust repoVersion below
+  version = "0.40.1"; # When updating, also check if the repo version changed and adjust repoVersion below
   rev = "v${version}";
 
   passthru.repoVersion = "18";
@@ -18,7 +18,7 @@ buildGoModule rec {
   # Kubo makes changes to its source tarball that don't match the git source.
   src = fetchurl {
     url = "https://github.com/ipfs/kubo/releases/download/${rev}/kubo-source.tar.gz";
-    hash = "sha256-qGqJ2Gb0BYcY7yxunAFDguc8IgzDIP9680+tKrKFvsY=";
+    hash = "sha256-O6mSFDKj1DdTMGhg5Q6L0hiLW9CUyUq9uyFz9Xjmm4s=";
   };
 
   # tarball contains multiple files/directories
