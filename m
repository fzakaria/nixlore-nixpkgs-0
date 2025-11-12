From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nimble: Adopted by nim team
Date: Wed, 12 Nov 2025 08:16:50 +0000
Message-ID: <460881.patch.d593ad5488e1@nixpkgs.nixlore.dev>
In-Reply-To: <460881@nixpkgs.nixlore.dev>
References: <460881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460881/commits/d593ad5488e121ff64644ebdb229ba9e22910345
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nimble/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nimble/package.nix b/pkgs/by-name/ni/nimble/package.nix
index 851f1a9f143a..f0b71115ca19 100644
--- a/pkgs/by-name/ni/nimble/package.nix
+++ b/pkgs/by-name/ni/nimble/package.nix
@@ -42,7 +42,7 @@ buildNimPackage (
       changelog = "https://github.com/nim-lang/nimble/releases/tag/v${final.version}";
       license = lib.licenses.bsd3;
       mainProgram = "nimble";
-      maintainers = [ lib.maintainers.daylinmorgan ];
+      teams = [ lib.teams.nim ];
     };
   }
 )
