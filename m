From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zsh-powerlevel10k: 1.20.15 -> 1.21.0
Date: Wed, 25 Nov 2026 03:44:10 +0000
Message-ID: <592805.patch.068fc5b618db@nixpkgs.nixlore.dev>
In-Reply-To: <592805@nixpkgs.nixlore.dev>
References: <592805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592805/commits/068fc5b618db6ee95cb89f6f86ccaf1159093c70
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetch the v1.21.0 tag instead of a pinned revision.

Assisted-by: Claude Code
---
 pkgs/by-name/zs/zsh-powerlevel10k/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-powerlevel10k/package.nix b/pkgs/by-name/zs/zsh-powerlevel10k/package.nix
index d947dd73ae4b..a125bed3cc2e 100644
--- a/pkgs/by-name/zs/zsh-powerlevel10k/package.nix
+++ b/pkgs/by-name/zs/zsh-powerlevel10k/package.nix
@@ -9,14 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "powerlevel10k";
-  version = "1.20.15";
+  version = "1.21.0";
 
   src = fetchFromGitHub {
     owner = "romkatv";
     repo = "powerlevel10k";
-    # upstream doesn't seem to use tags anymore
-    rev = "36f3045d69d1ba402db09d09eb12b42eebe0fa3b";
-    hash = "sha256-BRJyGn+gTGUWifpJ1ziBKVHACcWw+R5N/HdUi8HzSvY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Plv/JqwPjat0JLW4sKw6KdoB2v4Ol0zSFIldHqj5ku0=";
   };
 
   strictDeps = true;
