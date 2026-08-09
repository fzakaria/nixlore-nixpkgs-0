From: "robin" <me@robinwobin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luajit_2_1: 2.1.1774638290 -> 2.1.1785577137
Date: Sun, 09 Aug 2026 12:00:16 +0000
Message-ID: <550756.patch.670a1650c2b9@nixpkgs.nixlore.dev>
In-Reply-To: <550756@nixpkgs.nixlore.dev>
References: <550756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550756/commits/670a1650c2b924f116a77b493b306bbf2ec7f104
X-GitHub-Login: comfysage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes https://github.com/NixOS/nixpkgs/issues/548383

Co-authored-by: june <me@koi.rip>
---
 pkgs/development/interpreters/luajit/2.1.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/luajit/2.1.nix b/pkgs/development/interpreters/luajit/2.1.nix
index 84c188166673..e7f48f19a432 100644
--- a/pkgs/development/interpreters/luajit/2.1.nix
+++ b/pkgs/development/interpreters/luajit/2.1.nix
@@ -8,13 +8,13 @@
 callPackage ./default.nix {
   # The patch version is the timestamp of the git commit,
   # obtain via `cat $(nix-build -A luajit_2_1.src)/.relver`
-  version = "2.1.1774638290";
+  version = "2.1.1785577137";
 
   src = fetchFromGitHub {
     owner = "LuaJIT";
     repo = "LuaJIT";
-    rev = "fbb36bb6bfa88716a47c58bcf9ce9f2ef752abac";
-    hash = "sha256-BqH66q38mJpIYJgPiSPt7I0B3VLBvuDRRTiMJ7ldkBI=";
+    rev = "4886b676a698acc4bbdf54adfabb3e33a8c020e8";
+    hash = "sha256-3nTyPcphBQN2segb5bxBgvrWHodN/ckRy4AGS8lDL44=";
   };
 
   inherit self passthruFun;
