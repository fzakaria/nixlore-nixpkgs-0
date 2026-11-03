From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf-zsh-plugin: 1.0.0-unstable-2026-09-07 -> 1.0.0-unstable-2026-11-02
Date: Tue, 03 Nov 2026 00:43:01 +0000
Message-ID: <582487.patch.55177b934739@nixpkgs.nixlore.dev>
In-Reply-To: <582487@nixpkgs.nixlore.dev>
References: <582487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582487/commits/55177b9347396821ff6d84130b30dc2fd126845a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fz/fzf-zsh-plugin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fz/fzf-zsh-plugin/package.nix b/pkgs/by-name/fz/fzf-zsh-plugin/package.nix
index 856fd53e94c7..c0321880bcef 100644
--- a/pkgs/by-name/fz/fzf-zsh-plugin/package.nix
+++ b/pkgs/by-name/fz/fzf-zsh-plugin/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "fzf-zsh-plugin";
-  version = "1.0.0-unstable-2026-09-07";
+  version = "1.0.0-unstable-2026-11-02";
 
   src = fetchFromGitHub {
     owner = "unixorn";
     repo = "fzf-zsh-plugin";
-    rev = "e3894e83a3e8a3e8751456d56c51bb49b34e8d2b";
-    hash = "sha256-MN5CbwzTT7G0zZIkXcZNrmcey7g85ODG28/fQq9+wbQ=";
+    rev = "824f508faa36ca5fdbeefaf471393acb0b2c5415";
+    hash = "sha256-xcg8vszfpaSaxGc2UL0ReFXqX9oTz1iRfSVIAyHL7fE=";
   };
 
   strictDeps = true;
