From: "Alin" <alin@alin.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: alanpearce -> alinnow
Date: Sun, 01 Feb 2026 15:09:08 +0000
Message-ID: <485952.patch.db79482a1e37@nixpkgs.nixlore.dev>
In-Reply-To: <485952@nixpkgs.nixlore.dev>
References: <485952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485952/commits/db79482a1e37be51c423cdab03ea2628311ca22d
X-GitHub-Login: alinnow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                 | 12 ++++++------
 pkgs/by-name/hb/hblock/package.nix              |  2 +-
 pkgs/by-name/ma/maid/package.nix                |  2 +-
 pkgs/by-name/zs/zsh-history-to-fish/package.nix |  2 +-
 4 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5a0c74731483..072880c7f489 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1049,12 +1049,6 @@
     github = "ALameLlama";
     githubId = 55490546;
   };
-  alanpearce = {
-    email = "alan@alanpearce.eu";
-    github = "alanpearce";
-    githubId = 850317;
-    name = "Alan Pearce";
-  };
   alapshin = {
     email = "alapshin@fastmail.com";
     github = "alapshin";
@@ -1338,6 +1332,12 @@
       }
     ];
   };
+  alinnow = {
+    name = "Alin";
+    email = "alin@alin.ovh";
+    github = "alinnow";
+    githubId = 850317;
+  };
   alirezameskin = {
     email = "alireza.meskin@gmail.com";
     github = "alirezameskin";
diff --git a/pkgs/by-name/hb/hblock/package.nix b/pkgs/by-name/hb/hblock/package.nix
index fb7959f3c321..d03b5c45e32e 100644
--- a/pkgs/by-name/hb/hblock/package.nix
+++ b/pkgs/by-name/hb/hblock/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "hblock";
     homepage = "https://github.com/hectorm/hblock";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ alanpearce ];
+    maintainers = with lib.maintainers; [ alinnow ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/ma/maid/package.nix b/pkgs/by-name/ma/maid/package.nix
index e760d2c32aee..ed9ca9e3cab1 100644
--- a/pkgs/by-name/ma/maid/package.nix
+++ b/pkgs/by-name/ma/maid/package.nix
@@ -18,7 +18,7 @@ bundlerApp rec {
     description = "Rule-based file mover and cleaner in Ruby";
     homepage = "https://github.com/maid/maid";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ alanpearce ];
+    maintainers = with lib.maintainers; [ alinnow ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/zs/zsh-history-to-fish/package.nix b/pkgs/by-name/zs/zsh-history-to-fish/package.nix
index 1e6862ac12c6..794935b559ab 100644
--- a/pkgs/by-name/zs/zsh-history-to-fish/package.nix
+++ b/pkgs/by-name/zs/zsh-history-to-fish/package.nix
@@ -38,7 +38,7 @@ python3.pkgs.buildPythonApplication rec {
     description = "Bring your ZSH history to Fish shell";
     homepage = "https://github.com/rsalmei/zsh-history-to-fish";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ alanpearce ];
+    maintainers = with lib.maintainers; [ alinnow ];
     mainProgram = "zsh-history-to-fish";
   };
 }
