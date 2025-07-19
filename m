From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] raylib: add ngi team
Date: Sat, 19 Jul 2025 19:13:03 +0000
Message-ID: <426735.patch.37f87de319b3@nixpkgs.nixlore.dev>
In-Reply-To: <426735@nixpkgs.nixlore.dev>
References: <426735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426735/commits/37f87de319b37607b72457f1285ec4865f696040
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Raylib is an NLNet project:
https://nlnet.nl/project/raylib/
https://www.linkedin.com/posts/raysan_raylib-ngi-nextgenerationinternet-activity-7345732253567574018-4YRB/?rcm=ACoAADyZ0vQBoCUt2JOTethDjZsJRzy2cop5UK0

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ra/raylib/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ra/raylib/package.nix b/pkgs/by-name/ra/raylib/package.nix
index b60d1a9d2f63..27fc69c073f6 100644
--- a/pkgs/by-name/ra/raylib/package.nix
+++ b/pkgs/by-name/ra/raylib/package.nix
@@ -81,6 +81,7 @@ lib.checkListOfEnum "${pname}: platform"
         homepage = "https://www.raylib.com/";
         license = lib.licenses.zlib;
         maintainers = [ lib.maintainers.diniamo ];
+        teams = [ lib.teams.ngi ];
         platforms = lib.platforms.all;
         changelog = "https://github.com/raysan5/raylib/blob/${finalAttrs.version}/CHANGELOG";
       };
