From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.forgejo: Adopt by forgejo team
Date: Mon, 15 Dec 2025 19:14:32 +0000
Message-ID: <471108.patch.073b575e450e@nixpkgs.nixlore.dev>
In-Reply-To: <471108@nixpkgs.nixlore.dev>
References: <471108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471108/commits/073b575e450e3c4f3f05b2b45ee59e28d3ecf0b3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 078dd5303a3075363b5f5c78ce221d1861f17489)
---
 nixos/tests/forgejo.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
index cbf5df3f9060..3574b93edec5 100644
--- a/nixos/tests/forgejo.nix
+++ b/nixos/tests/forgejo.nix
@@ -31,11 +31,7 @@ let
 
     {
       name = "forgejo-${type}";
-      meta.maintainers = with lib.maintainers; [
-        bendlas
-        emilylange
-        tebriel
-      ];
+      meta.maintainers = lib.teams.forgejo.members;
 
       nodes = {
         server =
