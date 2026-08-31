From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vala: add gnome team
Date: Mon, 31 Aug 2026 06:12:15 +0000
Message-ID: <558253.patch.07c10f527044@nixpkgs.nixlore.dev>
In-Reply-To: <558253@nixpkgs.nixlore.dev>
References: <558253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558253/commits/07c10f52704423ce0f1f1ce1dc596ce2776e1f59
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/vala/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/vala/default.nix b/pkgs/development/compilers/vala/default.nix
index 17847cb1ae04..65c4d3a1af0a 100644
--- a/pkgs/development/compilers/vala/default.nix
+++ b/pkgs/development/compilers/vala/default.nix
@@ -119,7 +119,10 @@ let
           antono
           jtojnar
         ];
-        teams = [ lib.teams.pantheon ];
+        teams = [
+          lib.teams.gnome
+          lib.teams.pantheon
+        ];
       };
     }
   );
