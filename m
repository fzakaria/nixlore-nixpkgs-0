From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] yquake2-ctf: 1.07 -> 1.13
Date: Thu, 19 Nov 2026 16:26:03 +0000
Message-ID: <590514.patch.726785895572@nixpkgs.nixlore.dev>
In-Reply-To: <590514@nixpkgs.nixlore.dev>
References: <590514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590514/commits/726785895572d5f02fcb78cb0fe441b816549fc4
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/yq/yquake2/games.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yq/yquake2/games.nix b/pkgs/by-name/yq/yquake2/games.nix
index 3d3f11032438..f8de785a028c 100644
--- a/pkgs/by-name/yq/yquake2/games.nix
+++ b/pkgs/by-name/yq/yquake2/games.nix
@@ -8,9 +8,9 @@ let
   games = {
     ctf = {
       id = "ctf";
-      version = "1.07";
+      version = "1.13";
       description = "'Capture The Flag' for Yamagi Quake II";
-      sha256 = "0i9bwhjvq6yhalrsbzjambh27fdzrzgswqz3jgfn9qw6k1kjvlin";
+      sha256 = "sha256-4obmF/GkR+JDEPKCo45B8d/vjA6qpJ4y7YMFSo2lvjM=";
     };
 
     ground-zero = {
