From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nim: Adopted by Nim team
Date: Wed, 12 Nov 2025 08:16:49 +0000
Message-ID: <460881.patch.d3952e0cd81e@nixpkgs.nixlore.dev>
In-Reply-To: <460881@nixpkgs.nixlore.dev>
References: <460881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460881/commits/d3952e0cd81e7186869dd472399b4662b12881be
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nim-unwrapped-2_2/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix b/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix
index b3bfa71a0a38..bf24c32192d6 100644
--- a/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix
+++ b/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix
@@ -176,9 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://nim-lang.org/";
     license = licenses.mit;
     mainProgram = "nim";
-    maintainers = with maintainers; [
-      eveeifyeve
-    ];
+    teams = [ lib.teams.nim ];
   };
 
 })
