From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/26] bonfire: add julm as maintainers
Date: Fri, 07 Aug 2026 02:45:51 +0000
Message-ID: <550073.patch.b177cfbf511f@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073/commits/b177cfbf511fd65f230f50656559bc0d19895a1d
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bonfire/generic.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bonfire/generic.nix b/pkgs/by-name/bo/bonfire/generic.nix
index d2c794276419..35905292327e 100644
--- a/pkgs/by-name/bo/bonfire/generic.nix
+++ b/pkgs/by-name/bo/bonfire/generic.nix
@@ -947,7 +947,10 @@ beamPkgs.mixRelease (
           agpl3Only
           cc0
         ];
-        teams = [ lib.teams.ngi ];
+        teams = with lib.maintainers; [
+          julm
+          lib.teams.ngi
+        ];
         mainProgram = "bonfire";
       };
     };
